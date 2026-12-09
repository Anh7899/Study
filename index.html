<?php
declare(strict_types=1);
// Standalone PHP 8+; no database, Composer, or ZipArchive required.
function xml(string $s): string {return htmlspecialchars(preg_replace('/[^\x09\x0A\x0D\x20-\x{D7FF}\x{E000}-\x{FFFD}\x{10000}-\x{10FFFF}]/u','',$s) ?? '', ENT_XML1|ENT_QUOTES|ENT_SUBSTITUTE,'UTF-8');}
function para(string $s, string $style=''):string {return '<w:p>'.($style?'<w:pPr><w:pStyle w:val="'.$style.'"/></w:pPr>':'').'<w:r><w:t xml:space="preserve">'.xml($s).'</w:t></w:r></w:p>';}
function table(array $rows): string { $out='<w:tbl><w:tblPr><w:tblW w:w="0" w:type="auto"/><w:tblBorders><w:top w:val="single" w:sz="4" w:color="CBD5E1"/><w:left w:val="single" w:sz="4" w:color="CBD5E1"/><w:bottom w:val="single" w:sz="4" w:color="CBD5E1"/><w:right w:val="single" w:sz="4" w:color="CBD5E1"/><w:insideH w:val="single" w:sz="4" w:color="CBD5E1"/><w:insideV w:val="single" w:sz="4" w:color="CBD5E1"/></w:tblBorders></w:tblPr><w:tblGrid><w:gridCol w:w="4600"/><w:gridCol w:w="4400"/></w:tblGrid>'; foreach($rows as $i=>$row){$out.='<w:tr><w:trPr><w:cantSplit/>'.($i===0?'<w:tblHeader/>':'').'</w:trPr>';foreach($row as $j=>$v){$out.='<w:tc><w:tcPr><w:tcW w:w="'.($j===0?'4600':'4400').'" w:type="dxa"/>'.($i===0?'<w:shd w:fill="E8F3FB"/>':'').'</w:tcPr>'.para((string)$v).'</w:tc>';}$out.='</w:tr>';}return $out.'</w:tbl>';}
function zipStore(array $files):string { $data='';$cd='';foreach($files as $name=>$content){$crc=crc32($content);$len=strlen($content);$offset=strlen($data);$n=strlen($name);$data.=pack('VvvvvvVVVvv',0x04034b50,20,0,0,0,33,$crc,$len,$len,$n,0).$name.$content;$cd.=pack('VvvvvvvVVVvvvvvVV',0x02014b50,20,20,0,0,0,33,$crc,$len,$len,$n,0,0,0,0,0,$offset).$name;}return $data.$cd.pack('VvvvvVVv',0x06054b50,0,0,count($files),count($files),strlen($cd),strlen($data),0);}
if (($_SERVER['REQUEST_METHOD'] ?? 'GET')==='POST' && isset($_GET['export'])) {
  $raw=$_POST['report']??''; if(!is_string($raw)||strlen($raw)>300000){http_response_code(400);exit('Dữ liệu không hợp lệ');}
  $r=json_decode($raw,true); if(!is_array($r)||!isset($r['sections'])||!is_array($r['sections'])||count($r['sections'])>30){http_response_code(400);exit('Dữ liệu không hợp lệ');}
  $str=static fn($v):string=>is_scalar($v)?(string)$v:'';
  $body=para('PHIẾU LƯỢNG GIÁ PHỤC HỒI CHỨC NĂNG HÔ HẤP','Title');
  foreach(($r['patient']??[]) as $k=>$v){$body.=para($str($k).': '.$str($v));}
  $body.=para('Bản hỗ trợ ghi nhận học tập/lâm sàng; cần người phụ trách kiểm tra.','Note');
  foreach($r['sections'] as $i=>$s){if(!is_array($s))continue; $body.=para(($i+1).'. '.$str($s['title']??''),'Heading1');$body.=para('Trạng thái: '.$str($s['status']??''));$body.=para('Kết quả: '.$str($s['result']??''));$rows=[['Nội dung','Ghi nhận']];foreach(($s['rows']??[]) as $row){if(is_array($row)&&count($row)===2)$rows[]=[$str($row[0]),$str($row[1])];}if(count($rows)>1)$body.=table($rows);if(!empty($s['note']))$body.=para('Ghi chú: '.$str($s['note']));if(!empty($s['source']))$body.=para('Tham khảo: '.$str($s['source']),'Note');}
  $body.=para('Người thực hiện: ........................................      Người kiểm tra: ........................................');
  $ns='http://schemas.openxmlformats.org/wordprocessingml/2006/main';
  $doc='<?xml version="1.0" encoding="UTF-8" standalone="yes"?><w:document xmlns:w="'.$ns.'"><w:body>'.$body.'<w:sectPr><w:pgSz w:w="11906" w:h="16838"/><w:pgMar w:top="1134" w:right="1134" w:bottom="1134" w:left="1134"/></w:sectPr></w:body></w:document>';
  $styles='<?xml version="1.0" encoding="UTF-8"?><w:styles xmlns:w="'.$ns.'"><w:docDefaults><w:rPrDefault><w:rPr><w:rFonts w:ascii="Arial" w:hAnsi="Arial"/><w:sz w:val="22"/></w:rPr></w:rPrDefault><w:pPrDefault><w:pPr><w:spacing w:after="90" w:line="276" w:lineRule="auto"/></w:pPr></w:pPrDefault></w:docDefaults><w:style w:type="paragraph" w:default="1" w:styleId="Normal"><w:name w:val="Normal"/></w:style><w:style w:type="paragraph" w:styleId="Title"><w:name w:val="Title"/><w:pPr><w:keepNext/><w:spacing w:after="240"/></w:pPr><w:rPr><w:b/><w:color w:val="124C53"/><w:sz w:val="32"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Heading1"><w:name w:val="heading 1"/><w:pPr><w:keepNext/><w:spacing w:before="260" w:after="110"/></w:pPr><w:rPr><w:b/><w:color w:val="124C53"/><w:sz w:val="26"/></w:rPr></w:style><w:style w:type="paragraph" w:styleId="Note"><w:name w:val="Note"/><w:rPr><w:color w:val="475569"/><w:sz w:val="18"/></w:rPr></w:style></w:styles>';
  $files=['[Content_Types].xml'=>'<?xml version="1.0"?><Types xmlns="http://schemas.openxmlformats.org/package/2006/content-types"><Default Extension="rels" ContentType="application/vnd.openxmlformats-package.relationships+xml"/><Default Extension="xml" ContentType="application/xml"/><Override PartName="/word/document.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.document.main+xml"/><Override PartName="/word/styles.xml" ContentType="application/vnd.openxmlformats-officedocument.wordprocessingml.styles+xml"/></Types>','_rels/.rels'=>'<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/officeDocument" Target="word/document.xml"/></Relationships>','word/document.xml'=>$doc,'word/styles.xml'=>$styles,'word/_rels/document.xml.rels'=>'<?xml version="1.0"?><Relationships xmlns="http://schemas.openxmlformats.org/package/2006/relationships"><Relationship Id="rId1" Type="http://schemas.openxmlformats.org/officeDocument/2006/relationships/styles" Target="styles.xml"/></Relationships>'];
  $zip=zipStore($files);$filename=preg_replace('/[^a-zA-Z0-9_-]/','',$str($r['filename']??'PHCN'));header('Content-Type: application/vnd.openxmlformats-officedocument.wordprocessingml.document');header('Content-Disposition: attachment; filename="'.($filename?:'PHCN').'.docx"');header('Content-Length: '.strlen($zip));header('Cache-Control: no-store');echo $zip;exit;
}
header('Cache-Control: no-store');
?><!doctype html>
<html lang="vi">
<head>
<meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<meta name="theme-color" content="#eaf4fc">
<title>PHCN Hô hấp | Hồ sơ lượng giá</title>
<link rel="stylesheet" href="style.css"><script defer src="app.js"></script>
</head>
<body>
<header class="site-header">
  <div class="header-inner">
    <div class="brand">
      <span class="logo" aria-hidden="true"><svg viewBox="0 0 48 48" role="img"><path d="M20 7h8v13h13v8H28v13h-8V28H7v-8h13z"/></svg></span>
      <div><strong>PHCN Hô hấp</strong><small>HỒ SƠ LƯỢNG GIÁ LÂM SÀNG</small></div>
    </div>
    <div class="header-actions"><span class="local-tag"><span class="local-dot"></span> Lưu trên thiết bị</span><button id="exportAll" class="primary"><span>↓</span> Xuất Word tất cả</button></div>
  </div>
</header>
<main class="page-shell">
  <section class="intro">
    <div class="intro-copy">
      <div class="eyebrow"><span class="eyebrow-line"></span> BỘ CÔNG CỤ LƯỢNG GIÁ</div>
      <h1>Hồ sơ phục hồi<br class="desktop-break"> chức năng hô hấp</h1>
      <p>Đánh giá có hệ thống · Theo dõi tiến triển · Hỗ trợ lập kế hoạch phục hồi</p>
      <div class="hero-tags"><span>● COPD</span><span>● Hô hấp</span><span>● PHCN</span></div>
    </div>
    <div class="progress-card">
      <div class="progress-card-top"><span>TIẾN ĐỘ LƯỢNG GIÁ</span><span class="progress-icon">✓</span></div>
      <div class="progress-number"><strong id="progressText">0/17</strong><span>phiếu đã lưu</span></div>
      <progress id="progress" value="0" max="17"></progress>
      <div class="progress-foot"><span><i class="legend-dot complete"></i><b id="doneCount">0</b> đã đánh giá</span><span><i class="legend-dot pending"></i><b id="todoCount">17</b> chưa hoàn tất</span></div>
    </div>
  </section>

  <section class="patient panel">
    <div class="sectionhead"><div class="section-title"><span class="section-icon">▣</span><div><h2>Thông tin lần khám</h2><p>Nhập thông tin tối thiểu để nhận diện phiếu đánh giá</p></div></div><button id="reset" class="quiet">↻ Tạo hồ sơ mới</button></div>
    <div class="patientgrid">
      <label>Mã bệnh nhân<input id="patientCode" placeholder="VD: BN-001" autocomplete="off"></label>
      <label>Tuổi (năm)<input id="patientAge" type="number" min="1" max="120" placeholder="Tuổi"></label>
      <label>Giới tính<select id="patientGender"><option value="">— Chọn —</option><option value="Nam">Nam</option><option value="Nữ">Nữ</option></select></label>
      <label>Ngày giờ đánh giá<input id="patientDate" type="datetime-local"></label>
      <label>Chiều cao (cm)<input id="patientHeight" type="number" min="50" max="250" step="0.1" placeholder="VD: 165"></label>
      <label>Cân nặng (kg)<input id="patientWeight" type="number" min="10" max="400" step="0.1" placeholder="VD: 58"></label>
      <label>Chẩn đoán / tình trạng<input id="patientDiagnosis" placeholder="COPD, sốt…"></label>
    </div>
    <p class="patient-helper">Tuổi, giới tính, chiều cao và cân nặng có thể được dùng để tính quãng đường 6MWD dự đoán theo công thức trong Hướng dẫn COPD Bộ Y tế 2026.</p>
    <label class="inline acute-toggle"><input type="checkbox" id="acute"><span><strong>Bệnh nhân đang sốt, đợt cấp chưa ổn định hoặc nghi nhiễm trùng cấp</strong><small>Kích hoạt cảnh báo an toàn cho các mục cần gắng sức / đo tối đa.</small></span></label>
    <small class="privacy-note">Dữ liệu lưu cục bộ trên trình duyệt này. Không nhập thông tin định danh thật trên máy dùng chung.</small>
  </section>

  <div class="warning" id="safety"><span class="warning-symbol">!</span><div><strong>An toàn trước lượng giá</strong><p>Nếu người bệnh đang sốt, đợt cấp hoặc chưa ổn định, ưu tiên đánh giá lâm sàng và theo dõi dấu hiệu sinh tồn; trì hoãn 6MWT, thử sức cơ kháng lực và các nghiệm pháp gắng sức cho đến khi được người phụ trách xác nhận an toàn. NEWS2 không thay thế đánh giá cấp cứu.</p></div></div>

  <div class="workspace">
    <aside class="sidebar">
      <div class="asidehead"><div class="sidebar-heading"><div><h2>Danh mục lượng giá</h2><p>Chọn một phiếu để bắt đầu</p></div><span class="folder-count">17</span></div>
        <div class="search-wrap"><span>⌕</span><input id="search" placeholder="Tìm thang đánh giá…" aria-label="Tìm thang"></div>
        <select id="filter" aria-label="Lọc trạng thái"><option value="all">Tất cả trạng thái</option><option value="done">Đã đánh giá</option><option value="todo">Chưa hoàn tất</option><option value="defer">Trì hoãn / không áp dụng</option></select>
      </div>
      <nav id="folders" aria-label="Các thang đánh giá"></nav>
      <div class="sidebar-foot"><span class="mini-shield">✓</span><span>Phiếu đánh giá được lưu trên thiết bị này</span></div>
    </aside>
    <section class="panel detail" id="detail" aria-live="polite"></section>
  </div>
  <footer><span>PHCN Hô hấp · Công cụ hỗ trợ học tập và ghi nhận tại giường bệnh</span><span id="storageStatus"></span><span>Công cụ hỗ trợ ghi nhận; không thay thế phiếu gốc, hướng dẫn chuyên môn hoặc chỉ định của bác sĩ.</span></footer>
</main>
</body></html>
