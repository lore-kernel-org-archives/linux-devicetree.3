Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796993529;
	b=yzw0iHOjJa1K4mw2oNRquAFEVcwO48Y5vV9Zshi1EsCxmzzvllh1BZep3uadY8imasFR
	 VcQft6YyWyYQWfuy1bts1+tHc4/uvli33kYGIY4RZpPxDd14SBJQQgrUUQzukwVhoFqyW
	 1wz9BSK2HKD/LXNG2fkT9lJLWnzX0lNG8ypRZRHhif3NQP4nbwD03gR9uaQ7juL/dn1wC
	 KJAZOAFF7Q5ghCySWp+FqwiBbVqGh/j3VroLK0Dd2dNnJ6MChyc1VX6njb8fzQtmNTSCc
	 FxIeBoSzLIbThZQdjc0o7+GjH92Uq1OSdpTHWdhdlloI9JqFdFb4jcEe/EK8Vtjx4JQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796993529;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
	b=vSxjsmSynaIrT88Y/2o3bZ0s6eGI0xuCbrZP3NakyHOYMj90MV2JrGYYP3bk5PXfyLNY
	 g+onhGEni0XCtWChlguuPrhfK7GXQk/oFXMHXRnTZmWhNxyH22wyBO5hqVRLLpntLgroU
	 Ov3FqNzzUlRgN7OhQseDwf21R3gv9RiTIVmWg5s+ksjDVwpZ+/JDbfzjvRyC85VrE6Dd+
	 PfKUKGVlcz8YlO04bW5ijrZca0XRykb7OYY1ktV1FkCJIlvdVlHZnoi0ny53K4ZwIeo+J
	 LB3c/HPsW62hCu+7JhXzJRObh5Up8XYJCoJj0d1Ie4gL4c8kRTzgWxh2bya6kdfL/HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69F0D606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:52:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69F0D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=CaRO0M8S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UrWd4MVK
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pCc3074224
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:52:07 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0Q
	diWUFOHw=; b=CaRO0M8Scenoe8c+aB7kMH02im/FTXtDythdtfNItirGrj1rNhj
	8pBn03W1m2VhzQueiQHggNfTGTBq+O3Y2FnHgKQTZJ3NxiWswuzXJMmaiuQ371U0
	6Bh0pqtqVelNw+BVdyPISO9ZIzDqWCjn+Xo5ihUW103iQoIHEcEv1iPPyPxwpx9f
	ON9pOZUQJgxPywALk67kpxCsdY6If/+ZgLtJRtrYVKJ08UhlO/X8EQfa84oxI+tj
	LjFFZgYt3Bm2ohXoM8EflG/M3Pl0AhHGKbDucFEts6Fycg0vT2kGAsrwq7Lks+xz
	nPdT/iBlEWNmAFTVnmQIVY7jbujnHI4QQhQ==
Received: from mail-pl1-f199.google.com (mail-pl1-f199.google.com [209.85.214.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbt91b8h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 12:52:07 +0000 (GMT)
Received: by mail-pl1-f199.google.com with SMTP id d9443c01a7336-2f0578f1d51so13590355ad.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 04:52:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796993526; x=1797598326; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=UrWd4MVK9WR3zMP7x5l6Z6SFi0EjSHtcJja0duCqIrumcGbfRW8vu/DeAvNF58JQm9
         lRT3ySnp46YeJtO6UDQggHNqbg/0eLuCp9OxvB23eSot7ThyRXLujnzPzoS2ImxKyrn/
         REymFRl7/XqVLVOMyGMNhv3vsLJNWX0mXLYRJYvl8VbNmaNr7KI9yKzKETlWvbaJfqWZ
         r5Lpk70zuQNUMk0F8LGM+rvErVIAJFcVeH4oKb6bNGpI+wXrb7XMEkijXNJbu3FygZqF
         ArnwEtkgOdabM7Xc9RnatcBv7W0Z/M8Sb5iFujuqM1J8TxrRX4+xbd8d65nc3MJPkKe1
         0KKw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796993526; x=1797598326;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=oafN/LoNDiyBjdyIWZbkdxxZZ0CRHps4n0QdiWUFOHw=;
        b=CCrANgXg20XZ9PVX3m1IuCLpichI0GZegFPSwTElldkXMXm8RbAYdhSqYgTrnHCzF1
         d9LRgqq7vGoj7ryVlKKCbIkOKkyR7JVYQfOQ5Yh/XNy9DSpcQC5HK6TkwMe5trOoSqwp
         m3OSJ780IUga3CYuA3L3eTTz4Tq3gChWD+7E/xrOJogEjc2/1Cd16mAjwt9gtygM/cf+
         8sWV6ISECVKA8P07r088wCmmqmX+7kvHIl8qgCeAlt9EutJxzhrLUB9G3rx/rBiD+Ai6
         zCtZz0LIOtopJ0/QlQR+T60gU7RIUMwJywLoIFWWmbarqvChCOj0qwt6fmHKKIb+FPAc
         8kCw==
X-Forwarded-Encrypted: i=1; AL+hErF0h4s0ctdF+kXbfdL9f5xR0byPNxR6VtKIkZNtRJxaRBZ7rBdEZcsXpGZYRW7Dmsm3IbTIZlrW7Gb3@vger.kernel.org
X-Gm-Message-State: AB4q+uGz3VbGCduoucmipQtazyAilQ1wfrmZVYC3qFhhvIYIdwMrskyP
	i4KV8y0nAu3qlIYGKJlHhd3v8NwCyV30Kwiiz7GbLIv63n0w+gxpDF/QDjIT9bgY7Vawc1M7+mS
	gGB/frkwqdBPrCNI42XDhtepS3zK1XqpzZj7tlz/HRRUx2IUgh1fNyi1y19RHV8C4z9PS2sJa
X-Gm-Gg: AZFdTZeN+KoUWGoDCV001OSUa1CkJ86xWSzjW+xS0I9RNBn+3VNAi8SUCn4hFAewASJ
	VEe1TA7kza+D4xOUnGLnddW3T4n1GBDhg3ZtmoPqWj/fZdmm6ZYQwnYi+JZwVcE6OYvImL4ZSs6
	CsU0R5o0BNOH7BTdydYps5uxBJCUynEDKQ1amYnUYRn2r0Xv5q6eoyVBHwCulzUbBDok11vQM4W
	WKSLIp0UwE0UQjazDfyDFvf6jx2+KqgFLTjv+JxBL9p6l5cElt+50TVOcCtzo7Vgi5WVuc5K0Wt
	3veMuQQpUNIrRYQyC6lbkK5U2Wei4YJDTDfNqJlWoYpNigPwC/wozfO797shgDNZ1K3Fb6H4kj1
	QbiI817E1Oy/vph9NRlTaTdLzqDwSIFh3UWIJdQfj/DcqdgUgqUiUK+0zPkJeKQRrEs5SW7xKzb
	z9rDwSZJyFzBYLXqTK3kv+Lz8C/qnVH/ZRLSMMg2UWwK0bbbMDULzVcKU=
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515193a91.14.1796993525982;
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
X-Received: by 2002:a17:90b:4a03:b0:3b4:9a2:9a2f with SMTP id 98e67ed59e1d1-3b8ba6d7c40mr2515163a91.14.1796993525499;
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
Received: from hu-ymg-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf488d69sm3627799a91.6.2026.12.11.04.52.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 04:52:05 -0800 (PST)
From: Yadu M G <yadu.mg@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Praveen Talari <praveen.talari@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-spi@vger.kernel.org,
        devicetree@vger.kernel.org, Bartosz Golaszewski <brgl@kernel.org>
Subject: [PATCH] spi: dt-bindings: qcom,sa8255p-geni-spi: Rename Seca compatible to SA8787P
Date: Fri, 11 Dec 2026 18:21:58 +0530
Message-ID: <73c143e6ad6c724d1a7a27c7a40cba5f89cc9e0a.1796993518.git.yadu.mg@oss.qualcomm.com>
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
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX044nLzmVMGVf
 xeJOvOviLw1JqMc4spT7bHL4rewRAkwwFN4jxvyH66lfu8jZEErG4RhFKR0GC2ahaz3YIstpTAW
 VRvnjbfVj5pv3W94TY4txdQP0K4v4WY=
X-Authority-Analysis: v=2.4 cv=VJBIDNPX c=1 sm=1 tr=0 ts=6b1bf1f7 cx=c_pps
 a=JL+w9abYAAE89/QcEU+0QA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=VwQbUJbxAAAA:8
 a=EUspDBNiAAAA:8 a=mCTc0ofCtbTkP_OFR8AA:9 a=324X-CrmTo6CU4MGRt3R:22
X-Proofpoint-GUID: YUC8GrqWAQjnlXSuoz_QR3gTMXA3Bl2B
X-Proofpoint-ORIG-GUID: YUC8GrqWAQjnlXSuoz_QR3gTMXA3Bl2B
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA1MSBTYWx0ZWRfX6B82Hqnsxw4P
 P+yXM7N61Aml2FZV9VUW1nZztMkQhnbb3UfKdYu5W3foWuprU3BtV2S/AgloVbrxLBOGMfmF6LN
 93UCbRQTGaodm2/kCop6ASdzNgjH0tM80fgS2tC2XhPeFQnZpBTrNeWQ6KxSAq3kinPn6V4kZEz
 Ut/Cg+ospLfLWSexPHN3TMyxONnZG7lhvsOMTApmK6XQaed0xnAKtTG2YXGdqVAjzhyunN/rGfx
 UikVidqjv2xg/4JBWFVXbszQriGpMzlrtHx9vW00imWtp80jhYr4PJbZoKWfNtdnCYukpq0ad6F
 phhCn8pHDXoVY21m/nV/UXh3kKxOZ8wBO249M54HyHts+9sipk1lhdv1nKbXUH5Bcn4a3SCNQqP
 42Ek8xZBZZKzUQPkN02JFDlq6UJaTtxXDeSgfJJXPJ8xvCxHEfFH4vNIAeGBWyS0tMbDWs/UCi6
 sMb6vfay2cHYGJTF5GQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 bulkscore=0 impostorscore=0 lowpriorityscore=0 suspectscore=0
 priorityscore=1501 clxscore=1015 adultscore=0 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110051

Commit bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca
SoC") added the "qcom,secaau-geni-spi" compatible. However, the
automotive (GearVM), firmware-managed variant uses
"qcom,sa8787p-geni-spi" as compatible with a fallback to
"qcom,sa8255p-geni-spi". Replace it and fold it into the enum with
"qcom,sa8797p-geni-spi".

No devicetree or driver uses the old compatible.

Fixes: bd27156d0b85 ("spi: dt-bindings: Add compatible for Qualcomm Seca SoC")
Signed-off-by: Yadu M G <yadu.mg@oss.qualcomm.com>
---
This replaces the v3 posting, which was sent as a full patch after v1
had already been applied:
https://lore.kernel.org/r/496043a7003917719f7eb8fc77ba4a8d22fc9de6.1796843568.git.yadu.mg@oss.qualcomm.com

The Seca SoC and board device trees using this compatible are posted at:
https://lore.kernel.org/r/20261202-seca-base-dts-v2-0-43d1951f68e7@oss.qualcomm.com
That series still uses the old qcom,secaau-* names; Bartosz will post
its v3 with this compatible.
---
 .../devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml     | 7 +++----
 1 file changed, 3 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
index 7eb8b02253f1..af9ac24debe4 100644
--- a/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
+++ b/Documentation/devicetree/bindings/spi/qcom,sa8255p-geni-spi.yaml
@@ -14,10 +14,9 @@ properties:
     oneOf:
       - const: qcom,sa8255p-geni-spi
       - items:
-          - const: qcom,sa8797p-geni-spi
-          - const: qcom,sa8255p-geni-spi
-      - items:
-          - const: qcom,secaau-geni-spi
+          - enum:
+              - qcom,sa8787p-geni-spi
+              - qcom,sa8797p-geni-spi
           - const: qcom,sa8255p-geni-spi
 
   reg:

base-commit: e73827450243c9142d17aea3e806e45116e0f629
-- 
2.43.0

