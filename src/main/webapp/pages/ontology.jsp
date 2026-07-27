<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-020 온톨로지-LLM 결합 지식추론 : 추론경로 시각화 · 지식그래프 · SPARQL · LLM 설명
     [Track D] 다중 네임스페이스 · 추론엔진 상태 · 노드 클릭 인터랙션 · RAG 메타 · 모델 메타바 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>AI 서비스</span><span>온톨로지-LLM 지식추론</span></div>

  <div class="page-head">
    <div>
      <h2>온톨로지-LLM 결합 지식추론 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-020 · 지식그래프 + 벡터검색 결합 · 시맨틱 추론 · 추론 경로 시각화 · LLM 자연어 설명</div>
    </div>
    <div class="actions">
      <button class="btn sm">SPARQL 실행</button>
      <button class="btn sm">추론 결과 내보내기</button>
      <button class="btn primary sm">추론 저장</button>
    </div>
  </div>

  <!-- 모델 메타데이터 바 -->
  <div class="model-meta" style="margin-bottom:12px">
    <span class="mm-item"><span class="mm-label">모델</span><span class="mm-value">KR-LLM-70B v1.3</span></span>
    <span class="mm-item"><span class="mm-label">그래프DB</span><span class="mm-value">Apache Jena Fuseki</span></span>
    <span class="mm-item"><span class="mm-label">추론</span><span class="mm-value">OWL-RL</span></span>
  </div>

  <!-- 다중 네임스페이스 패널 -->
  <div class="panel">
    <div class="p-head">다중 네임스페이스 관리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl">
        <caption>온톨로지 네임스페이스별 트리플/클래스/속성/버전 현황</caption>
        <thead><tr><th scope="col">네임스페이스</th><th scope="col">URI</th><th scope="col">트리플 수</th><th scope="col">클래스 수</th><th scope="col">속성 수</th><th scope="col">버전</th><th scope="col">상태</th></tr></thead>
        <tbody>
          <tr><td><b>NCS</b> (국가직무능력표준)</td><td class="nowrap"><code>http://kr_ncs.org/</code></td><td class="num">1,284</td><td class="num">312</td><td class="num">94</td><td>2024개정</td><td><span class="badge ok">활성</span></td></tr>
          <tr><td><b>KECO</b> (한국고용직업분류)</td><td class="nowrap"><code>http://kr_keco.org/</code></td><td class="num">842</td><td class="num">186</td><td class="num">52</td><td>2024</td><td><span class="badge ok">활성</span></td></tr>
          <tr><td><b>법령</b> (직업훈련 관련 법령)</td><td class="nowrap"><code>http://kr_law.org/</code></td><td class="num">564</td><td class="num">88</td><td class="num">37</td><td>2026-06</td><td><span class="badge ok">활성</span></td></tr>
        </tbody>
      </table>
      <div class="divider" style="margin:14px 16px"></div>
      <div style="padding:0 16px 14px">
        <div style="font-weight:600;font-size:13px;margin-bottom:8px">크로스 온톨로지 매핑 (owl:equivalentClass / skos:exactMatch)</div>
        <table class="tbl">
          <caption>온톨로지 간 동등/정확일치 매핑 현황</caption>
          <thead><tr><th scope="col">소스 (네임스페이스)</th><th scope="col">매핑관계</th><th scope="col">타겟 (네임스페이스)</th><th scope="col">매핑신뢰도</th></tr></thead>
          <tbody>
            <tr><td class="nowrap">ncs:Competency</td><td><code>owl:equivalentClass</code></td><td class="nowrap">keco:Occupation</td><td class="num ok">0.94</td></tr>
            <tr><td class="nowrap">ncs:NCS20020 (스마트제조)</td><td><code>skos:exactMatch</code></td><td class="nowrap">keco:K212 (제어자동화)</td><td class="num ok">0.91</td></tr>
            <tr><td class="nowrap">ncs:relatedTo</td><td><code>owl:equivalentProperty</code></td><td class="nowrap">law:regulates</td><td class="num warn">0.78</td></tr>
            <tr><td class="nowrap">ncs:hasComponent</td><td><code>skos:exactMatch</code></td><td class="nowrap">keco:requiresSkill</td><td class="num ok">0.88</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 추론엔진 상태 -->
  <div class="panel">
    <div class="p-head">추론엔진 및 materialization 상태</div>
    <div class="p-body">
      <div class="model-meta" style="margin-bottom:10px">
        <span class="mm-item"><span class="mm-label">추론엔진</span><span class="mm-value">OWL-RL + RDFS++</span></span>
        <span class="mm-item"><span class="mm-label">마지막 materialization</span><span class="mm-value">2026-07-24 03:00</span></span>
        <span class="mm-item"><span class="mm-label">추론 트리플 증분</span><span class="mm-value">127건</span></span>
        <span class="mm-item"><span class="mm-label">상태</span><span class="mm-value" style="color:var(--ok)">정상</span></span>
      </div>
      <div class="flex" style="gap:8px">
        <button class="btn primary sm" id="reReasonBtn">추론 재실행</button>
        <button class="btn sm">증분 트리플 조회</button>
        <span class="txt-muted" style="font-size:12px">다음 예정 materialization: 2026-07-25 03:00</span>
      </div>
    </div>
  </div>

  <!-- 추론 파이프라인 시각화 -->
  <div class="panel">
    <div class="p-head">추론 경로 시각화 (Pipeline) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="flow-pipe">
        <div class="flow-node"><div class="fn-ico"><span class="icon icon-search" aria-hidden="true"></span></div><div class="fn-t">질의</div><div class="fn-d">"스마트제조 관련 NCS는?"</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">vect</div><div class="fn-t">벡터검색</div><div class="fn-d">Top-K=5 · cosine 0.81+</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">ent</div><div class="fn-t">엔티티추출</div><div class="fn-d">NCS코드 3건</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico"><span class="icon icon-graph" aria-hidden="true"></span></div><div class="fn-t">지식그래프탐색</div><div class="fn-d">2-hop · 12노드</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">ctx</div><div class="fn-t">확장컨텍스트</div><div class="fn-d">트리플 38건</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node ai"><div class="fn-ico"><span class="icon icon-robot" aria-hidden="true"></span></div><div class="fn-t">LLM응답</div><div class="fn-d">신뢰도 0.89</div></div>
      </div>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 지식그래프 노드 시각화 -->
    <div class="panel">
      <div class="p-head">지식그래프 노드 관계 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="kg-canvas">
          <div class="kg-node center" data-node="NCS20020" data-label="스마트제조" data-type="ncs:Competency" style="top:90px;left:200px">스마트제조<br><span class="kg-code">NCS20020</span></div>
          <div class="kg-node" data-node="NCS200201" data-label="PLC제어" data-type="ncs:Competency" style="top:10px;left:60px">PLC제어<br><span class="kg-code">NCS200201</span></div>
          <div class="kg-node" data-node="NCS200202" data-label="자동화시스템" data-type="ncs:Competency" style="top:10px;left:340px">자동화시스템<br><span class="kg-code">NCS200202</span></div>
          <div class="kg-node" data-node="NCS200203" data-label="산업용통신" data-type="ncs:Competency" style="top:170px;left:30px">산업용통신<br><span class="kg-code">NCS200203</span></div>
          <div class="kg-node" data-node="NCS200204" data-label="센서네트워크" data-type="ncs:Competency" style="top:170px;left:370px">센서네트워크<br><span class="kg-code">NCS200204</span></div>
          <div class="kg-node" data-node="NCS200205" data-label="MES" data-type="ncs:Competency" style="top:250px;left:200px">MES<br><span class="kg-code">NCS200205</span></div>
          <div class="kg-edge" style="top:55px;left:135px">relatedTo</div>
          <div class="kg-edge" style="top:55px;left:280px">subClassOf</div>
          <div class="kg-edge" style="top:130px;left:110px">hasComponent</div>
          <div class="kg-edge" style="top:130px;left:300px">hasComponent</div>
          <div class="kg-edge" style="top:215px;left:140px">dependsOn</div>
          <div class="kg-edge" style="top:215px;left:250px">dependsOn</div>
        </div>
        <div class="txt-muted" style="font-size:11px;margin-top:6px">노드를 클릭하면 속성·연결 정보를 확인할 수 있습니다.</div>
        <div class="divider"></div>
        <div class="tag-list">
          <span class="kw">NCS</span><span class="kw">KECO</span><span class="kw">법령</span>
          <span class="tag">RDF 트리플 2,690건</span>
          <span class="tag">네임스페이스 3개</span>
          <span class="badge ok">SPARQL 엔드포인트 활성</span>
        </div>
      </div>
    </div>

    <!-- 노드 속성 팝업 -->
    <div class="panel" id="nodePanel" style="display:none">
      <div class="p-head">노드 속성 상세 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body" id="nodePanelBody"></div>
    </div>

    <!-- SPARQL 쿼리 -->
    <div class="panel">
      <div class="p-head">SPARQL 쿼리 실행</div>
      <div class="p-body">
        <div class="fld"><label for="sparqlEndpoint">엔드포인트</label><input type="text" id="sparqlEndpoint" value="http://kr-kg:3030/ncs/sparql" style="flex:1;min-width:0" /></div>
        <textarea rows="8" style="width:100%;font-family:Consolas,monospace;font-size:12px;border:1px solid var(--line);border-radius:4px;padding:8px">PREFIX ncs: <http://kr_ncs.org/ncs#>
PREFIX rdfs: <http://www.w3.org/2000/01/rdf-schema#>

SELECT ?code ?label ?parent WHERE {
  ?node a ncs:Competency ;
        ncs:code ?code ;
        rdfs:label ?label ;
        ncs:relatedTo ?parent .
  FILTER(CONTAINS(?label, "스마트제조"))
}
LIMIT 10</textarea>
        <div class="flex" style="margin-top:8px"><button class="btn primary sm" id="sparqlRun">실행</button><span class="txt-muted" style="font-size:12px">실행시간 128ms · 5건</span></div>
        <div class="divider"></div>
        <table class="tbl">
          <caption>SPARQL 쿼리 결과</caption>
          <thead><tr><th scope="col">code</th><th scope="col">label</th><th scope="col">parent</th></tr></thead>
          <tbody>
            <tr><td class="nowrap">NCS20020</td><td>스마트제조</td><td>NCS20000 (기계·금속)</td></tr>
            <tr><td class="nowrap">NCS200201</td><td>PLC제어</td><td>NCS20020</td></tr>
            <tr><td class="nowrap">NCS200202</td><td>자동화시스템</td><td>NCS20020</td></tr>
            <tr><td class="nowrap">NCS200203</td><td>산업용통신</td><td>NCS20020</td></tr>
            <tr><td class="nowrap">NCS200204</td><td>센서네트워크</td><td>NCS20020</td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 추론 규칙 결과 + LLM 설명 -->
  <div class="grid cols-2">
    <div class="panel">
      <div class="p-head">추론 규칙 적용 결과 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body tight">
        <table class="tbl">
          <caption>적용된 추론 규칙 및 결과</caption>
          <thead><tr><th scope="col">규칙</th><th scope="col">전제(Subject)</th><th scope="col">추론결과</th><th scope="col">신뢰도</th></tr></thead>
          <tbody>
            <tr><td class="nowrap">rdfs:subClassOf</td><td>PLC제어</td><td>스마트제조 하위직무</td><td class="num ok">0.94</td></tr>
            <tr><td class="nowrap">ncs:hasComponent</td><td>스마트제조</td><td>자동화시스템 포함</td><td class="num ok">0.91</td></tr>
            <tr><td class="nowrap">ncs:dependsOn</td><td>MES</td><td>산업용통신 의존</td><td class="num ok">0.88</td></tr>
            <tr><td class="nowrap">owl:TransitiveProperty</td><td>센서네트워크</td><td>스마트제조 연관(2-hop)</td><td class="num warn">0.76</td></tr>
            <tr><td class="nowrap">ncs:equivalentSkill</td><td>PLC제어</td><td>FA제어 (외부온톨로지)</td><td class="num warn">0.72</td></tr>
          </tbody>
        </table>
      </div>
    </div>

    <div class="panel">
      <div class="p-head">LLM 자연어 설명 (XAI) <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="xai">
          <div class="x-title">추론 결과를 자연어로 설명합니다 <span class="ai-tag">AI 생성</span></div>
          <div class="factors">
            <div class="f">벡터유사도<b>0.87</b></div>
            <div class="f">그래프신뢰도<b>0.91</b></div>
            <div class="f">트리플 일치<b>38/40</b></div>
            <div class="f">종합신뢰도<b>0.89</b></div>
          </div>
          <p style="font-size:13px;margin:8px 0">질의 "스마트제조 관련 NCS"에 대해 벡터검색으로 5건의 후보 엔티티를 추출하고, 지식그래프에서 2-hop 탐색(12노드)을 수행했습니다. <b>스마트제조(NCS20020)</b>를 중심으로 PLC제어·자동화시스템·산업용통신·센서네트워크가 하위 직무로 연결되며, 이는 직업능력개발사업법상 기계·금속 직군의 직무법정훈련 요건 검토 시 참조 가능한 NCS 코드군입니다.</p>
          <div id="ontoRagMeta" style="margin:8px 0"></div>
          <div class="txt-muted" style="font-size:12px;margin-bottom:4px">참조 트리플 (RDF)</div>
          <ul class="src-list">
            <li>ncs:NCS20020 ncs:relatedTo ncs:NCS200201</li>
            <li>ncs:NCS20020 ncs:hasComponent ncs:NCS200202</li>
            <li>ncs:NCS200204 rdfs:subClassOf ncs:NCS20020</li>
          </ul>
        </div>
      </div>
    </div>
  </div>
</div>

<style>
.flow-pipe{display:flex;align-items:stretch;gap:0;flex-wrap:wrap}
.flow-node{flex:1;min-width:110px;background:#fff;border:1px solid var(--line);border-radius:8px;padding:12px 10px;text-align:center;font-size:12px}
.flow-node.ai{background:var(--ai-bg);border-color:#cdb8f5}
.flow-node .fn-ico{font-size:18px;font-weight:700;color:var(--accent)}
.flow-node.ai .fn-ico{color:var(--ai)}
.flow-node .fn-t{font-weight:600;margin-top:4px;color:var(--gov-blue-dark)}
.flow-node.ai .fn-t{color:var(--ai)}
.flow-node .fn-d{color:var(--muted);font-size:11px;margin-top:3px}
.flow-arrow{display:flex;align-items:center;justify-content:center;padding:0 6px;font-size:20px;color:var(--accent);font-weight:700}
.kg-canvas{position:relative;height:300px;background:#fbfcfe;border:1px solid var(--line);border-radius:8px}
.kg-node{position:absolute;width:110px;text-align:center;background:#fff;border:2px solid var(--accent);border-radius:8px;padding:8px 6px;font-size:12px;font-weight:600;cursor:pointer;transition:box-shadow .15s,transform .15s}
.kg-node:hover{box-shadow:0 4px 12px rgba(44,123,229,.3);transform:translateY(-1px)}
.kg-node.center{background:var(--gov-blue-light);border-color:var(--gov-blue)}
.kg-node .kg-code{display:block;font-size:10px;color:var(--muted);font-weight:400;margin-top:2px}
.kg-edge{position:absolute;font-size:10px;color:var(--accent);background:#fbfcfe;padding:1px 4px;border:1px dashed var(--line);border-radius:3px}
.node-prop{font-size:13px}
.node-prop dl{margin:0}
.node-prop dt{font-weight:600;color:var(--gov-blue-dark);margin-top:8px}
.node-prop dd{margin:2px 0 0 0;color:var(--muted)}
.node-prop .edge-row{display:flex;gap:6px;align-items:center;padding:4px 0;border-bottom:1px dashed var(--line);font-size:12px}
.node-prop .edge-row:last-child{border-bottom:0}
</style>

<script>
(function(){
  // 노드 속성 데이터
  var NODE_DATA = {
    'NCS20020':{label:'스마트제조', type:'ncs:Competency', ns:'NCS', props:{code:'NCS20020', parent:'NCS20000 (기계·금형)', level:'대분류'}, edges:[['relatedTo','NCS200201 PLC제어'],['hasComponent','NCS200202 자동화시스템'],['hasComponent','NCS200203 산업용통신'],['hasComponent','NCS200204 센서네트워크']]},
    'NCS200201':{label:'PLC제어', type:'ncs:Competency', ns:'NCS', props:{code:'NCS200201', parent:'NCS20020 스마트제조', level:'소분류'}, edges:[['subClassOf','NCS20020 스마트제조'],['equivalentSkill','FA제어 (KECO)']]},
    'NCS200202':{label:'자동화시스템', type:'ncs:Competency', ns:'NCS', props:{code:'NCS200202', parent:'NCS20020 스마트제조', level:'소분류'}, edges:[['hasComponent-of','NCS20020 스마트제조']]},
    'NCS200203':{label:'산업용통신', type:'ncs:Competency', ns:'NCS', props:{code:'NCS200203', parent:'NCS20020 스마트제조', level:'소분류'}, edges:[['dependsOn','NCS200205 MES'],['hasComponent-of','NCS20020 스마트제조']]},
    'NCS200204':{label:'센서네트워크', type:'ncs:Competency', ns:'NCS', props:{code:'NCS200204', parent:'NCS20020 스마트제조', level:'소분류'}, edges:[['subClassOf','NCS20020 스마트제조'],['dependsOn','NCS200203 산업용통신']]},
    'NCS200205':{label:'MES', type:'ncs:Competency', ns:'NCS', props:{code:'NCS200205', parent:'NCS20020 스마트제조', level:'소분류'}, edges:[['dependsOn','NCS200203 산업용통신']]}
  };

  function showNode(id){
    var d = NODE_DATA[id];
    if(!d) return;
    var html = '<div class="node-prop">'
      + '<div style="font-weight:700;font-size:15px;color:var(--gov-blue-dark);margin-bottom:4px">'+d.label+' <span class="badge neutral">'+d.ns+'</span></div>'
      + '<dl><dt>노드 ID</dt><dd>'+id+'</dd>'
      + '<dt>유형</dt><dd><code>'+d.type+'</code></dd>';
    $.each(d.props, function(k,v){ html += '<dt>'+k+'</dt><dd>'+v+'</dd>'; });
    html += '<dt>연결된 간선 ('+d.edges.length+')</dt><dd style="margin-left:0">';
    $.each(d.edges, function(i,e){
      html += '<div class="edge-row"><span class="kw">'+e[0]+'</span><span>'+e[1]+'</span></div>';
    });
    html += '</dd></dl></div>';
    $('#nodePanelBody').html(html);
    $('#nodePanel').slideDown(120);
  }

  $('.kg-node').on('click', function(){ showNode($(this).data('node')); });

  $('#sparqlRun').on('click', function(){
    var $t=$(this); var o=$t.text(); $t.text('실행 완료'); setTimeout(function(){ $t.text(o); },1200);
    window.demoToast('SPARQL 쿼리 실행 — 5건 반환 (128ms)', 'ok');
  });
  $('#reReasonBtn').on('click', function(){
    var $t=$(this); var o=$t.text(); $t.text('추론 중…'); setTimeout(function(){ $t.text('완료 (트리플 12건 증분)'); setTimeout(function(){ $t.text(o); },1400); },800);
    window.demoToast('추론 재실행 완료 — 트리플 12건 증분 (데모)', 'ok');
  });

  // RAG 메타데이터 위젯
  if(typeof ragMetaWidget==='function'){
    $('#ontoRagMeta').html(ragMetaWidget({chunks:8, topScore:0.83, embedding:'KR-SBERT-v2', contextTokens:1840}));
  }
})();
</script>
