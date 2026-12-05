import { useEffect, useState } from 'react'
import axios from 'axios'

const API = import.meta.env.VITE_API_URL || 'http://127.0.0.1:8000'
const examples = [
  'Which employees earn more than 8 LPA?',
  'Which department has the highest average salary?',
  'Show projects that are currently in progress.',
  'Which employees have more than three pending tasks?',
  'Show employees absent more than three days last month.',
]

export default function App() {
  const [question, setQuestion] = useState('')
  const [health, setHealth] = useState('Checking API…')
  const [busy, setBusy] = useState(false)
  const [error, setError] = useState('')
  const [result, setResult] = useState(null)
  const [tables, setTables] = useState([])

  useEffect(() => {
    axios.get(`${API}/health`).then(({ data }) => {
      setHealth(data.database === 'connected' ? 'Database connected' : 'Database unavailable')
    }).catch(() => setHealth('API unavailable'))
    axios.get(`${API}/api/schema`).then(({ data }) => setTables(data.tables || [])).catch(() => {})
  }, [])

  async function submit(event) {
    event.preventDefault()
    if (!question.trim()) return
    setBusy(true); setError(''); setResult(null)
    try {
      const { data } = await axios.post(`${API}/api/query`, { question })
      setResult(data)
    } catch (err) {
      setError(err.response?.data?.detail || 'Could not reach QueryPilot API. Check that the backend is running.')
    } finally { setBusy(false) }
  }

  return <main className="shell">
    <header className="topbar"><a className="brand" href="#top"><span className="brand-mark">Q</span> QueryPilot</a><span className="status"><i />{health}</span></header>
    <section className="hero" id="top">
      <div className="eyebrow">NATURAL LANGUAGE · SQL · INSIGHTS</div>
      <h1>Your company data.<br /><em>Just ask.</em></h1>
      <p className="intro">Ask questions in plain English. QueryPilot discovers your database schema, generates SQL with Gemini, validates it, and returns the results.</p>
      <form className="ask-card" onSubmit={submit}>
        <label htmlFor="question">What would you like to know?</label>
        <textarea id="question" value={question} onChange={e => setQuestion(e.target.value)} placeholder="e.g. Which department has the highest average salary?" rows="3" />
        <div className="ask-bottom"><span>Read-only queries · MySQL</span><button disabled={busy || question.trim().length < 3}>{busy ? 'Thinking…' : 'Ask QueryPilot'} <span>↗</span></button></div>
      </form>
      <div className="examples"><span className="small-label">TRY AN EXAMPLE</span><div className="chips">{examples.map(item => <button key={item} type="button" onClick={() => setQuestion(item)}>{item}</button>)}</div></div>
    </section>
    {error && <section className="result error"><strong>Something went wrong</strong><p>{error}</p></section>}
    {result?.needs_clarification && <section className="result"><div className="result-heading"><span className="small-label">CLARIFICATION NEEDED</span></div><p>{result.clarification_question}</p></section>}
    {result && !result.needs_clarification && <section className="result">
      <div className="result-heading"><div><span className="small-label">QUERY RESULTS</span><h2>{result.row_count} rows returned{result.truncated ? ' · first 200 shown' : ''}</h2></div><span className="success-pill">Validated SELECT</span></div>
      <div className="sql"><div className="sql-label">GENERATED SQL</div><pre>{result.sql}</pre></div>
      {result.columns?.length > 0 ? <div className="table-wrap"><table><thead><tr>{result.columns.map(c => <th key={c}>{c}</th>)}</tr></thead><tbody>{result.rows.map((row, i) => <tr key={i}>{result.columns.map(c => <td key={c}>{String(row[c] ?? '—')}</td>)}</tr>)}</tbody></table></div> : <p>No rows matched your question.</p>}
    </section>}
    <section className="schema-section"><div><span className="small-label">CONNECTED DATA</span><h2>Discovered database schema</h2><p>These tables and relationships are read directly from MySQL.</p></div><div className="schema-grid">{tables.map(table => <article className="schema-card" key={table.table}><h3>{table.table}</h3><span>{table.columns.length} columns</span><div>{table.columns.map(col => <small key={col.name}>{col.name}{col.primary_key ? ' · PK' : ''}</small>)}</div></article>)}</div>{!tables.length && <p className="muted">Schema will appear here when the backend and database are available.</p>}</section>
    <footer><span>QUERYPILOT</span><span>AI-assisted SQL · Built with FastAPI, MySQL & Gemini</span></footer>
  </main>
}
