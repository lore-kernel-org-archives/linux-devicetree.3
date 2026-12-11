Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796994042;
	b=yfOVMdPTJAst0XmNZvk0hUZBg4RRZY2Im2BWaSbqLj3WvmDjCH+RjzD/vcX2xJ06Obsw
	 rrkXkVEgD3jnMlqe+wkuEpLRmPuHuFinBFapJ843oKA9dscJ74FQxlc3k+uHd/d/9aZ7d
	 R/eDZ2T8j1pJ5Om51VECLc8kIqNucA7QTRbu3b8nmyLQhk/WlLFM77c2v6mP2PnaTWP2R
	 ASJbqDSJtSOxnhogBZzS5jI3s4g+/WnisBtHrh44huxEibUCuLakcR8OeRuZW9qo2FVP9
	 1urcUX7FSiyQvhDnJ2jaF8/7R+8MNy815QlwhHCa5FD9wju+2rsdpq0LXDCKXhvwctQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796994042;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
	b=vVtuvDVBJdsE6gzvmab07bYU4tQegc9/qs5YUGCbmdSMMo2iAIcq3vsU7S0WwyFDd3+B
	 x7rdnJfg9Q3d3soTMP/SUH7dlAd+nj67wpDS8V54LRfrdmASBvr6/jTQdmHF8Fu2w5tKI
	 eNxrXT7fcIii6cv5NEJxa/8EwYSiQcT+olMBwBseHUT4uGA++krRYT1LpqWbcPxK91lsd
	 OTA/gAUck9987JcuNqDeo+Ac6OIv9smczlpW2dB/8VXuhrXMbKJxWh564OhlrZNKVewKr
	 r6gn4L8pqDxqPXV/f1jcqBM0hsiFT2e0+1e5QvE0zW1KGhXizUB83I9hRXGf3Y3fRkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1FE47606A32E
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:00:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1FE47606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BpwS4N0y;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Gdb2MkfE
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pViL2956608
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460S
	JBsg+/CE=; b=BpwS4N0yAj8W6j6xpTOt2OdjzHrK/F0BZvNm7ZKX+7NF0EupXb0
	NGp6V+WDpVR4SO0Qplu5cPoGgzes+W35MMHz0Q5I7yr2X+nmDwgy8ovR8J6T4qef
	7fb2h9j4/F8DTVFxavsi306JnMmek8jCUA9bfYfQ70K75pQNnkgcgoRGK4xwqys1
	JIMwWMrUndaQlmdeEVBmfXLd4a72TFwrdQq8zFaSaUYDwgCqu2rVJmHkeDtnGqh+
	Q7pj3Sqe8QnOnmYIWCUz7osbYTFXdntHvjzpC0ib9xzLw1ILCVa/WbMPh9AT8voi
	2JV1EKRKDwf1jEdk22/SqBNzAvHmGAeM4XA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jg3hw31m9-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 13:00:41 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b574438300so1075739a91.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 05:00:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796994040; x=1797598840; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=Gdb2MkfEOkyQ+7h/+lT3yF2InK/vYKHIQUKrrnGGYAybbTN/yAzeRyPfdGBtEcAnCV
         mjHTFNV8fr0m592oGNcmo8CykG1XsXC5yWSZkoYHdcy972/sRESD3/zTYUb9eJAexUQT
         j25gduWyXLWvgLmAALXheoL6p7rmv1D7QHIEbwPEWtJehfY4NcbluZadXHc3TomVyLOf
         LZT6YyR5mPodtif/+zwJBrXEktibFdWG6X/0VLYHvkrj142JcPZjKCtdvXMLnEZ3cAan
         yFE24caYHgAQ1C3YLtF7zWrftu8bkc0ndPDRmZmRZHdoFftzDyqYLfeeWEk7ca+pbDuY
         UAUw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796994040; x=1797598840;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TYUf37h6hFN3qXn4whyyhQqrB7qrpKu460SJBsg+/CE=;
        b=WNPob3LMypY6fV9Pp8DvkULKL6UTgmyNwT//yfUI4y+1JgC7iJnMv37KRyeKv1zbtA
         /uqIYVEDtdj4oLjZvn6WxH2rBf6h6H6KcuhognYuxQfRuBE8azwUcG+3hE1Y4u0Ty4Pj
         oaifIBD415GEGLGbpSA5WV3XhmocYHDEwhcURtuevnAUXvilYLkU1d5z8d2HJNlTXhRE
         SNHeD/GNTrFzOAqevvj5eW6aTJXybIPWxDapaLizfXFJvSAuzhMwv5g4Qtm56PoOIeuX
         n6N0MyemJK+BRwzpingQQl9MWSWCx6I7qSTwa3Kv/4SjeOc8Khu83xlOfKm+yKyQYjhk
         zZCw==
X-Forwarded-Encrypted: i=1; AL+hErGUkPF9Q5S0M+frKkDk+MmFvGh5ZHI7Avya+A+gx5f/UhvBjSK0x6hYGOjk7EtHC0dVXLZR709fTWOa@vger.kernel.org
X-Gm-Message-State: AB4q+uEPg+nz32+KUszgG+zGMafSwDuWqtzggBdaOM3JwOogEetxagXj
	zYCY77eWX+SYhLNXLevpB01H6TpKV4gEFDJbAyByjSk40dT+vhThGQDGZxTV59eFarR90W9eewI
	gSN1c+mVote6bFBswTcNsp0XDgQ7wpFZBNcl5ZI4IpCxpCsGx43cJ7d8I1TcIwLwS
X-Gm-Gg: AZFdTZfrT9t7QlyMJ9kqqBuneP//PKB6fQxXPvak5Bunyrd6iYc/WLCWSSZYmlji9hr
	AFiGa8oudYxYXULjtdqBD9wz0kp3rR7zA8l4vCQyAk41K3/tLlsvgunXTeJA6y/PJdHaSEbZi8m
	a/t4TpCJTceqjuHOCAFYH801q89+owHA7CrbrJJocuBVAlfUM9f32K94i3BXD8MtcT/m3UH1aUw
	R7+REJikj3zWXANw0BooKvuZgMAk6gBkFjUEJNmSfJaVQhR1j32svf54XU4PTnCMSR8GkwJln4n
	h7Zp8C287DOAzX2ldpbAn/I76afK/PmNgWlAE6UgK29GbqN+8rSwhxBz5T+tTIvvIZpIIdVDjRR
	31Rb4Uh+PjLSP9YdNHnSB0PFHLejfqD3rVI9i7fcuj1QHkSgag1Gzh2n1L6ohQd4uenXy74dT5p
	mJG+SyasNzMarK7rYStrTNswBDQk3Gpf2tVUN80KyXkt9piDZWSwc+/GyI
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004637a91.46.1796994039933;
        Fri, 11 Dec 2026 05:00:39 -0800 (PST)
X-Received: by 2002:a17:90b:2887:b0:3b3:c44b:b779 with SMTP id 98e67ed59e1d1-3b8ba80f341mr2004524a91.46.1796994037785;
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf05b3edsm3682715a91.7.2026.12.11.05.00.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 05:00:37 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Alim Akhtar <alim.akhtar@samsung.com>,
        Bart Van Assche <bvanassche@acm.org>, Bean Huo <beanhuo@micron.com>,
        Stanley Jhu <stanleyjhu@google.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Kumar Dwivedi <ram.dwivedi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-scsi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH v4] scsi: ufs: dt-bindings: Add compatible for Seca SA8787P UFS Host Controller
Date: Fri, 11 Dec 2026 18:29:06 +0530
Message-ID: <89ff7849fac80d644e36c8df4f3da3c5e79069f7.1796993526.git.yadu.mg@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfXzBahVCPfoxsC
 6rNsBJ+fWftoTqXif4YIIOzyzH+oCoCiXe9Czh8LIgKDB7+o32eJk8Fa0VCrUPA+9fUdLsLo+XE
 sgi69lCiGDXmDTpbib5AIYy0IDQAMqsqdshZPQa19rxOyXBfvnF7v+wdP0LBP5hHyxyhvMyC6Vr
 cl/sIbIuWeQ9h/Eo9cBzJ+zIamkyNLKYQug/Tzqg5BHBZ4lwET5tG3Nr2s8DxydNcF8M8w4WuUd
 dr5oII7a1mKczxG6CfT5d7Nk1vl/OOK4tDY4RAWfDGF4wLGu7LKRJxlyYy539xApyUvvr2GPfV3
 +bEGFk2PEZaxT2Wy5lvcNVHvyy4XstrsDRHjjEMB7X514O06EN1q7yuym/JXCyPPLlNP+RwwWFa
 BknkWiFawb2bq7tho32KRpx5/Zf0YRaCKrX9o/c/GNG4wQnk+5z+LqmOJnuv+XdYnpTYNHDPHpD
 s+WxBA5Ua+PcblYOLCw==
X-Authority-Analysis: v=2.4 cv=ecCo7LEH c=1 sm=1 tr=0 ts=6b1bf3f9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=-HxXzDEun5oSb6KPOb8A:9 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-ORIG-GUID: rQVQRYjcPgaZi27Wfz9aiX21lMqrxsUC
X-Proofpoint-GUID: rQVQRYjcPgaZi27Wfz9aiX21lMqrxsUC
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX/9zexs92/53i
 7muiWpB9oQaWo/0zpXH8GxQMn9MCzhNI4OXSxNWa1eL4pWNLN2FW28J9/RCuCZJap5CTFKwtjaS
 5vP9Zo9qwvqCK1+QvNqo+Qhhy4KGw0c=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 bulkscore=0 clxscore=1015 spamscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Document the UFS host controller on the Qualcomm Seca SA8787P SoC,
where it is managed by firmware over SCMI and is compatible with the
SA8255P controller.

Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
Seca is a Qualcomm automotive SoC. The Seca SoC and board device
trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com

That series still uses the old qcom,secaau-ufshc name; Bartosz will
post its v3 with this compatible.

Changes in v4:
- Reword the commit message to match the I2C patch: describe the
  SA8787P model with firmware-managed resources, not Seca in general
  (Krzysztof)

Changes in v3:
- Use qcom,sa8787p-ufshc instead of qcom,secaau-ufshc: firmware-managed
  controllers use the SA8787P part number, as Nord does with SA8797P
  (Krzysztof, Bartosz)
- Reword the commit message and subject

Changes in v2:
- Fold the new compatible into an enum with the SA8797P entry
  (Krzysztof, Sashiko)
- Explain the qcom,secaau- prefix in the commit message (Sashiko)
- Rename to "SecaAU UFS Host Controller"; the Linux-managed
  qcom,seca-ufshc is documented separately by Bartosz:
  https://lore.kernel.org/r/20261127-seca-scsi-ufs-v1-1-4af7bb40c4aa@oss.qualcomm.com

v3: https://lore.kernel.org/r/d661a40b986e72a675a5315a7adec299833dca49.1796843892.git.yadu.mg@oss.qualcomm.com
v2: https://lore.kernel.org/r/2e02682435560e91d7e47ef5851054854e823249.1796217713.git.yadu.mg@oss.qualcomm.com
v1: https://lore.kernel.org/r/61136dcb5cde2c0cfe1b8f3a488e9edcf36043cf.1795517687.git.yadu.mg@oss.qualcomm.com
---
 Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
index 66d73e9025d6..d87b2b1f1540 100644
--- a/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
+++ b/Documentation/devicetree/bindings/ufs/qcom,sa8255p-ufshc.yaml
@@ -14,7 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-ufshc
       - items:
-          - const: qcom,sa8797p-ufshc
+          - enum:
+              - qcom,sa8787p-ufshc
+              - qcom,sa8797p-ufshc
           - const: qcom,sa8255p-ufshc
 
   reg:

base-commit: 0caf783ff13f7742f816097f9beab830026a5983
-- 
2.43.0

