<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%-- SFR-017 비정형 문서 구조화·전처리 자동화 : 업로드·9단계 파이프라인·문서목록·설정·추출결과·신뢰도 --%>
<div id="page-content" data-ai-page="true">
  <div class="breadcrumb"><span>AI 서비스</span><span>전처리 파이프라인</span></div>

  <div class="page-head">
    <div>
      <h2>비정형 문서 구조화·전처리 자동화 <span class="ai-tag">AI 생성</span></h2>
      <div class="desc">SFR-017 · 파일 업로드→형식인식→이미지보정→OCR/VLM 추출→표/차트 추출→텍스트 정제→청킹→임베딩→벡터DB 적재</div>
    </div>
    <div class="actions">
      <button class="btn sm">⚙ 파이프라인 설정</button>
      <button class="btn primary sm">전체 재처리</button>
    </div>
  </div>

  <!-- 업로드 영역 -->
  <div class="panel">
    <div class="p-head">문서 업로드</div>
    <div class="p-body">
      <div id="dropZone" style="border:2px dashed var(--accent);border-radius:8px;background:var(--gov-blue-light);padding:34px;text-align:center;cursor:pointer">
        <div style="font-size:40px;color:var(--accent)">⬆</div>
        <div style="font-weight:600;margin-top:8px">파일을 드래그하여 놓거나 클릭하여 선택</div>
        <div class="txt-muted" style="font-size:12px;margin-top:4px" id="dropHint">업로드 후 자동으로 전처리 파이프라인이 실행됩니다</div>
      </div>
      <div class="flex" style="margin-top:12px">
        <button class="btn primary" id="batchUpload">＋ 일괄 업로드</button>
        <span class="txt-muted" style="font-size:12px">지원 포맷</span>
        <div class="tag-list">
          <span class="tag">PDF</span><span class="tag">HWP</span><span class="tag">HWPX</span><span class="tag">DOCX</span><span class="tag">DOC</span>
          <span class="tag">XLSX</span><span class="tag">XLS</span><span class="tag">PPTX</span><span class="tag">PPT</span><span class="tag">TXT</span><span class="tag">HTML</span><span class="tag">이미지</span>
        </div>
        <span class="txt-muted" style="font-size:12px">최대 100MB/건</span>
      </div>
    </div>
  </div>

  <!-- 전처리 파이프라인 시각화 -->
  <div class="panel">
    <div class="p-head">전처리 파이프라인 시각화 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="flow-pipe">
        <div class="flow-node"><div class="fn-ico">📤</div><div class="fn-t">파일 업로드</div><div class="fn-d">처리 247건</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🏷️</div><div class="fn-t">형식 인식</div><div class="fn-d">PDF/HWP/IMG</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🧹</div><div class="fn-t">이미지 보정</div><div class="fn-d">신뢰도 94%</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node ai"><div class="fn-ico">🔍</div><div class="fn-t">OCR/VLM 추출</div><div class="fn-d">문자인식 96%</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node ai"><div class="fn-ico">📊</div><div class="fn-t">표/차트 추출</div><div class="fn-d">표인식 91%</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">✂️</div><div class="fn-t">텍스트 정제</div><div class="fn-d">정제 8단계</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🧩</div><div class="fn-t">청킹</div><div class="fn-d">3,842 청크</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🔢</div><div class="fn-t">임베딩</div><div class="fn-d">1024차원</div></div>
        <div class="flow-arrow">→</div>
        <div class="flow-node"><div class="fn-ico">🗃️</div><div class="fn-t">벡터DB 적재</div><div class="fn-d">3,842건</div></div>
      </div>
    </div>
  </div>

  <!-- 문서 목록 관리 -->
  <div class="panel">
    <div class="p-head">문서 목록 관리 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body tight">
      <table class="tbl" id="docListTbl">
        <caption>전처리 문서 목록</caption>
        <thead><tr><th>파일명</th><th>유형</th><th>크기</th><th>업로드일</th><th>처리 상태</th><th>청크수</th><th>신뢰도</th><th>작업</th></tr></thead>
        <tbody>
          <tr class="doc-row" data-idx="0" style="cursor:pointer"><td>과정심사매뉴얼_v3.pdf</td><td><span class="badge neutral">PDF</span></td><td class="num">4.2MB</td><td>2026-07-25</td><td><span class="badge ok">완료</span></td><td class="num">312</td><td class="num ok">96%</td><td><button class="btn sm">재처리</button> <button class="btn ghost sm">삭제</button> <button class="btn ghost sm doc-view">결과보기</button></td></tr>
          <tr class="doc-row" data-idx="1" style="cursor:pointer"><td>직업능력개발사업법_시행규칙.hwp</td><td><span class="badge neutral">HWP</span></td><td class="num">1.1MB</td><td>2026-07-24</td><td><span class="badge ok">완료</span></td><td class="num">860</td><td class="num ok">94%</td><td><button class="btn sm">재처리</button> <button class="btn ghost sm">삭제</button> <button class="btn ghost sm doc-view">결과보기</button></td></tr>
          <tr class="doc-row" data-idx="2" style="cursor:pointer"><td>스마트제조_시간표.jpg</td><td><span class="badge neutral">이미지</span></td><td class="num">820KB</td><td>2026-07-25</td><td><span class="badge warn">처리중</span></td><td class="num">—</td><td class="num">—</td><td><button class="btn sm">재처리</button> <button class="btn ghost sm">삭제</button> <button class="btn ghost sm doc-view">결과보기</button></td></tr>
          <tr class="doc-row" data-idx="3" style="cursor:pointer"><td>훈련비_산정지침.docx</td><td><span class="badge neutral">DOCX</span></td><td class="num">780KB</td><td>2026-07-23</td><td><span class="badge bad">오류</span></td><td class="num">—</td><td class="num">—</td><td><button class="btn sm">재처리</button> <button class="btn ghost sm">삭제</button> <button class="btn ghost sm doc-view">결과보기</button></td></tr>
          <tr class="doc-row" data-idx="4" style="cursor:pointer"><td>출석부_샘플.pdf</td><td><span class="badge neutral">PDF</span></td><td class="num">2.3MB</td><td>2026-07-22</td><td><span class="badge ok">완료</span></td><td class="num">540</td><td class="num ok">93%</td><td><button class="btn sm">재처리</button> <button class="btn ghost sm">삭제</button> <button class="btn ghost sm doc-view">결과보기</button></td></tr>
        </tbody>
      </table>
    </div>
  </div>

  <div class="grid cols-2">
    <!-- 전처리 설정 패널 -->
    <div class="panel">
      <div class="p-head">전처리 설정 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="fld"><label>이미지 보정</label></div>
        <div style="font-size:13px;padding-left:120px;margin-bottom:8px">
          <label style="font-weight:400;color:var(--text)"><input type="checkbox" checked /> 기울기보정</label>
          <label style="font-weight:400;color:var(--text);margin-left:12px"><input type="checkbox" checked /> 노이즈제거</label>
          <label style="font-weight:400;color:var(--text);margin-left:12px"><input type="checkbox" checked /> 해상도향상 300dpi</label>
        </div>
        <div class="fld"><label for="ocrLang">OCR 언어</label>
          <span class="tag-list"><span class="kw">한글</span><span class="kw">영문</span><span class="kw">숫자</span><span class="kw">특수문자</span></span>
        </div>
        <div class="fld"><label for="tblMerge">표 추출</label>
          <label style="font-weight:400;color:var(--text)"><input type="checkbox" id="tblMerge" checked /> 병합셀 인식</label>
        </div>
        <div class="fld"><label>텍스트 정제</label>
          <span class="tag-list"><span class="tag">공백제거</span><span class="tag">특수문자정제</span><span class="tag">중복제거</span><span class="tag">조사처리</span></span>
        </div>
        <div class="fld"><label for="ppChunk">청킹</label>
          <input type="number" id="ppChunk" value="512" style="width:90px" /> tokens ·
          <input type="number" id="ppOverlap" value="50" style="width:80px" /> overlap ·
          <select id="ppMethod" style="min-width:120px"><option>의미단위</option><option>고정크기</option><option>재귀적</option></select>
        </div>
        <div class="flex"><button class="btn primary sm">설정 저장</button><span class="txt-muted" style="font-size:12px">변경 시 향후 업로드에 적용</span></div>
      </div>
    </div>

    <!-- 신뢰도 게이지 -->
    <div class="panel">
      <div class="p-head">추출 신뢰도 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
      <div class="p-body">
        <div class="txt-muted" style="font-size:12px;margin-bottom:4px">전체 추출 신뢰도 (평균)</div>
        <div class="gauge" id="ppOverallGauge">
          <div class="bar"><i style="width:94%"></i></div>
          <div class="score"><span>0</span><b>94</b><span>100</span></div>
        </div>
        <div class="divider"></div>
        <div class="txt-muted" style="font-size:12px;margin-bottom:6px">단계별 신뢰도</div>
        <table class="tbl">
          <caption>단계별 추출 신뢰도</caption>
          <thead><tr><th>단계</th><th>신뢰도</th></tr></thead>
          <tbody>
            <tr><td>형식 인식</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:98%"></i></div><div class="hc-score ok">0.98</div></div></td></tr>
            <tr><td>이미지 보정</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:94%"></i></div><div class="hc-score ok">0.94</div></div></td></tr>
            <tr><td>OCR/VLM 추출</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:96%"></i></div><div class="hc-score ok">0.96</div></div></td></tr>
            <tr><td>표/차트 추출</td><td><div class="heat-cell"><div class="hc-bar"><i class="warn" style="width:91%"></i></div><div class="hc-score warn">0.91</div></div></td></tr>
            <tr><td>텍스트 정제</td><td><div class="heat-cell"><div class="hc-bar"><i class="ok" style="width:97%"></i></div><div class="hc-score ok">0.97</div></div></td></tr>
          </tbody>
        </table>
      </div>
    </div>
  </div>

  <!-- 추출 결과 미리보기 -->
  <div class="panel">
    <div class="p-head">추출 결과 미리보기 <span class="ai-tag" style="margin-left:auto">AI 생성</span></div>
    <div class="p-body">
      <div class="fld">
        <label for="docSelect">문서 선택</label>
        <select id="docSelect" style="min-width:320px">
          <option value="0">과정심사매뉴얼_v3.pdf</option>
          <option value="1">직업능력개발사업법_시행규칙.hwp</option>
          <option value="2">출석부_샘플.pdf</option>
        </select>
        <span class="txt-muted" style="font-size:12px" id="docMeta">312 청크 · 신뢰도 96%</span>
      </div>

      <div class="grid cols-2">
        <div>
          <div class="txt-muted" style="font-size:12px;margin-bottom:6px">추출 텍스트 <span class="ai-tag">AI 생성</span></div>
          <div id="ppText" style="border:1px solid var(--line);border-radius:6px;background:#fbfcfe;padding:12px;font-size:13px;line-height:1.7;min-height:180px;white-space:pre-wrap">제13조(직무법정훈련 요건) 직업능력개발사업법 시행규칙에 따라 법정훈련은 해당 직무와 최소 훈련시간을 충족하여야 한다. 직무관련성과 직업수행 필수성이 입증되어야 법정훈련으로 인정된다.</div>
        </div>
        <div>
          <div class="txt-muted" style="font-size:12px;margin-bottom:6px">추출 표 <span class="ai-tag">AI 생성</span></div>
          <table class="tbl" id="ppTable">
            <caption>VLM 추출 표 결과</caption>
            <thead><tr><th>구분</th><th>요건</th><th>비고</th></tr></thead>
            <tbody>
              <tr><td>해당 직무</td><td>기계·금속 (스마트제조)</td><td>NCS20020</td></tr>
              <tr><td>최소 시간</td><td>30시간 이상</td><td>집체 기준</td></tr>
              <tr><td>직무관련성</td><td>직업수행 필수</td><td>시행규칙 제13조</td></tr>
            </tbody>
          </table>
        </div>
      </div>

      <div class="divider"></div>
      <div class="txt-muted" style="font-size:12px;margin-bottom:6px">청크 목록 (메타데이터)</div>
      <table class="tbl" id="ppChunks">
        <caption>추출 청크 목록 (메타데이터 포함)</caption>
        <thead><tr><th>청크ID</th><th>문서ID</th><th>페이지</th><th>섹션</th><th>순서</th><th>스니펫</th></tr></thead>
        <tbody>
          <tr><td class="nowrap">c-001</td><td>DOC-013</td><td class="num">13</td><td>제13조</td><td class="num">1</td><td style="font-size:12px">직무법정훈련 요건은 해당 직무와 최소 훈련시간…</td></tr>
          <tr><td class="nowrap">c-002</td><td>DOC-013</td><td class="num">13</td><td>제13조</td><td class="num">2</td><td style="font-size:12px">직무관련성 입증 시 법정훈련으로 인정…</td></tr>
          <tr><td class="nowrap">c-003</td><td>DOC-013</td><td class="num">14</td><td>제14조</td><td class="num">3</td><td style="font-size:12px">위탁훈련의 수탁기관 등록 요건…</td></tr>
        </tbody>
      </table>
    </div>
  </div>
</div>

<style>
.flow-pipe{display:flex;align-items:stretch;gap:0;flex-wrap:wrap}
.flow-node{flex:1;min-width:96px;background:#fff;border:1px solid var(--line);border-radius:8px;padding:12px 8px;text-align:center;font-size:12px}
.flow-node.ai{background:var(--ai-bg);border-color:#cdb8f5}
.flow-node .fn-ico{font-size:20px}
.flow-node .fn-t{font-weight:600;margin-top:4px;color:var(--gov-blue-dark)}
.flow-node.ai .fn-t{color:var(--ai)}
.flow-node .fn-d{color:var(--muted);font-size:11px;margin-top:3px}
.flow-arrow{display:flex;align-items:center;justify-content:center;padding:0 4px;font-size:18px;color:var(--accent);font-weight:700}
</style>

<script>
(function(){
  // 파이프라인 단계별 메타데이터 (flow-node 클릭 시 상세 토스트)
  var stageMeta = [
    {t:'파일 업로드', d:'처리 247건', meta:'지원 포맷: PDF·HWP·DOCX·XLSX·PPTX·이미지 · 최대 100MB/건'},
    {t:'형식 인식', d:'PDF/HWP/IMG', meta:'MIME·매직바이트 기반 포맷 분류 → 후속 추출기 라우팅'},
    {t:'이미지 보정', d:'신뢰도 94%', meta:'기울기보정·노이즈제거·해상도향상 300dpi'},
    {t:'OCR/VLM 추출', d:'문자인식 96%', meta:'VLM 기반 문자·도표 인식 (AI 단계)'},
    {t:'표/차트 추출', d:'표인식 91%', meta:'셀 구조 복원·병합셀 인식 (AI 단계)'},
    {t:'텍스트 정제', d:'정제 8단계', meta:'공백·특수문자·중복·조사 정제'},
    {t:'청킹', d:'3,842 청크', meta:'512 tokens · overlap 50 · 의미단위'},
    {t:'임베딩', d:'1024차원', meta:'HRD-Embed-1B v2.0 벡터화'},
    {t:'벡터DB 적재', d:'3,842건', meta:'HNSW 인덱스 적재 완료'}
  ];
  $('.flow-node').on('click', function(){
    var i = $('.flow-node').index(this);
    var s = stageMeta[i] || {};
    window.demoToast('[' + (s.t||'단계') + '] ' + (s.meta||'파이프라인 단계'), 'info');
  });

  // 업로드 mock
  $('#dropZone, #batchUpload').on('click', function(){
    $('#dropHint').html('<span class="badge ok">업로드 완료</span> sample_doc.pdf · 전처리 파이프라인 실행 중…');
  });
  $('#dropZone').on('dragover', function(e){ e.preventDefault(); $(this).css('background','var(--ai-bg)'); })
    .on('dragleave drop', function(e){ e.preventDefault(); $(this).css('background','var(--gov-blue-light)'); });

  // 문서별 추출 결과
  var data = [
    {chunks:312, score:'96%', text:'제13조(직무법정훈련 요건) 직업능력개발사업법 시행규칙에 따라 법정훈련은 해당 직무와 최소 훈련시간을 충족하여야 한다. 직무관련성과 직업수행 필수성이 입증되어야 법정훈련으로 인정된다.',
     table:[['구분','요건','비고'],['해당 직무','기계·금속 (스마트제조)','NCS20020'],['최소 시간','30시간 이상','집체 기준'],['직무관련성','직업수행 필수','시행규칙 제13조']],
     chunks2:[['c-001','DOC-013','13','제13조','1','직무법정훈련 요건은 해당 직무와 최소 훈련시간…'],['c-002','DOC-013','13','제13조','2','직무관련성 입증 시 법정훈련으로 인정…'],['c-003','DOC-013','14','제14조','3','위탁훈련의 수탁기관 등록 요건…']]},
    {chunks:860, score:'94%', text:'직업능력개발사업법 시행규칙 제13조 본문. 법정훈련과 법정외훈련의 구분 기준 및 직무법정훈련 요건을 규정한다.',
     table:[['항목','내용'],['법정훈련','시행규칙 제13조 요건 충족'],['법정외훈련','요건 미충족 시 해당']],
     chunks2:[['c-101','DOC-007','13','본문','1','법정훈련과 법정외훈련 구분 기준…'],['c-102','DOC-007','14','제13조','2','직무법정훈련 최소시간 30시간…']]},
    {chunks:540, score:'93%', text:'수기출석부 서명 탐지 결과. VLM이 자필 서명 여부를 영역별로 분석하며 공란 또는 이미지 붙여넣기 의심 시 주의 분류.',
     table:[['날짜','서명상태'],['2026-07-21','유효 서명'],['2026-07-22','주의 — 의심']],
     chunks2:[['c-201','DOC-022','1','출석부','1','서명 영역 탐지 결과…'],['c-202','DOC-022','1','출석부','2','자필 여부 판단…']]}
  ];

  function renderDoc(i){
    var d = data[i];
    $('#docMeta').text(d.chunks+' 청크 · 신뢰도 '+d.score);
    $('#ppText').text(d.text);
    // 표
    var $tb = $('#ppTable thead tr').empty();
    d.table[0].forEach(function(h){ $tb.append('<th>'+h+'</th>'); });
    var $bd = $('#ppTable tbody').empty();
    for(var r=1;r<d.table.length;r++){
      var row='<tr>'; d.table[r].forEach(function(c){ row+='<td>'+c+'</td>'; }); row+='</tr>';
      $bd.append(row);
    }
    // 청크
    var $cb = $('#ppChunks tbody').empty();
    d.chunks2.forEach(function(c){
      $cb.append('<tr><td class="nowrap">'+c[0]+'</td><td>'+c[1]+'</td><td class="num">'+c[2]+'</td><td>'+c[3]+'</td><td class="num">'+c[4]+'</td><td style="font-size:12px">'+c[5]+'</td></tr>');
    });
  }
  // 문서 행 요약 메타(파일명/상태/청크/신뢰도) — row 클릭 시 의미 토스트
  var rowMeta = [
    {f:'과정심사매뉴얼_v3.pdf', st:'완료', ck:312, sc:'96%'},
    {f:'직업능력개발사업법_시행규칙.hwp', st:'완료', ck:860, sc:'94%'},
    {f:'스마트제조_시간표.jpg', st:'처리중', ck:null, sc:null},
    {f:'훈련비_산정지침.docx', st:'오류', ck:null, sc:null},
    {f:'출석부_샘플.pdf', st:'완료', ck:540, sc:'93%'}
  ];
  $('.doc-row').on('click', function(e){
    if($(e.target).closest('.btn, .doc-view').length) return; // 행내 버튼은 별도 처리
    e.stopPropagation(); // 글로벌 DISPLAY 일반 토스트 중복 방지
    var r = rowMeta[$(this).data('idx')] || {};
    window.demoToast(r.f + ' · ' + (r.st||'') + (r.ck!=null?(' · '+r.ck+'청크 · '+r.sc):' · 추출결과 없음'), r.st==='오류'?'warn':'info');
  });

  // 파이프라인 설정 버튼 → 전처리 설정 패널로 스크롤 이동 + 토스트
  $('.page-head .btn.sm').first().on('click', function(e){
    e.stopPropagation(); // 글로벌 .btn 라우팅 중복 방지
    var $p = $('.panel').filter(function(){ return $.trim($(this).find('.p-head').text()).indexOf('전처리 설정')>=0; });
    if($p.length){
      try{ $p[0].scrollIntoView({behavior:'smooth',block:'center'}); }catch(err){}
      $p.css('outline','2px solid var(--accent)').delay(1600).queue(function(n){ $(this).css('outline',''); n(); });
    }
    window.demoToast('파이프라인 설정 패널로 이동(데모)', 'info');
  });

  // 설정 저장 → 입력값 반영 토스트 (글로벌 저장 토스트 대신 구체화)
  $('.panel .flex .btn.primary.sm').on('click', function(e){
    e.stopPropagation(); // 글로벌 .btn 저장 라우팅 중복 방지
    var chunk = $('#ppChunk').val(), overlap = $('#ppOverlap').val(), method = $('#ppMethod').val();
    window.demoToast('전처리 설정 저장 · 청킹 '+chunk+'/'+overlap+' · '+method, 'ok');
  });

  // 신뢰도 게이지 렌더 (common.js renderGauge)
  renderGauge($('#ppOverallGauge'), 94);

  $('#docSelect').on('change', function(){ renderDoc($(this).val()); });
  $('.doc-view').on('click', function(e){ e.stopPropagation(); var idx=$(this).closest('tr').data('idx'); if(data[idx]){ $('#docSelect').val(idx); renderDoc(idx); } else { window.demoToast('추출 결과가 없습니다(처리중/오류 문서)', 'warn'); } });
  renderDoc(0);
})();
</script>