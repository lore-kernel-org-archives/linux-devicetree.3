Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797960120;
	b=z6ovGVCeuImJhmNtADftWhfOy3LUuUHRMYtI3MkxmxNHTgxK9ma7I+1wpujbE2Fs/3op
	 SMStJaY5V6PK3qSXNz94wcI0CjLlKqNVs9X4sNFck5PlOw7dnbQ3zx9WHgH4R03oN29B9
	 Dn/A/dF559u77CVKli72tsRX0ja4Wpr+GpZLc1/XSUCAz9MHkD/ugsz9dgsxBbHhTuHoF
	 RGjMueSQm34IQCG81cBqh3XpxSoqXlY0VLhWFuk/osdOindXxOKb8UgkGNWu+v3+dua+M
	 BRad2Y0MNcdBScH1cYlc8AJqS7bRu1wnObhqhcSDMfVwzWKRaFVBmw2IPOqJahda0qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797960120;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
	b=r50rpRxMGdwXd+ZNvxLixWBrpVyLzB2qmcabjofkdNPs3ApWd2sjnPINX1ruqGT4j/OI
	 mCbVEI8+D2RT+wAaLaTFanimG27FWLogHmP2p7Xl/uRQLslWC0Z3gaE1ZQP5CmNsD4O3M
	 IhNGBmN9cu0O27ahUz5kPaIbfFnl4Rc1bnXAkYZNgrB3QpJjX0h49bLjjfuz0UdZKSQMU
	 YMt1Ib6qjW3I+Jg2J0n4kmozdjGQ6HF9DTdPqSnG0dleMnlDr2fWmpBxb7YGIfzE1J/iB
	 v6Hqgo+5kbJ2pWqZAFb8NXuAbK7BHOfCcbIIYD71iMD8fPZv2nTee4tQu7GJdxhFw2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUGP5M7h;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6D47F606A33F
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:22:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6D47F606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=AMw50irs;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OUGP5M7h
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMH4Zv9833708
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:21:59 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=; b=AMw50irs2o9tj1PW
	zy6jK2xWjlbK4YdI5BGQNvkQVOXoDPsA/lvxCfdkTKNhL3Cs2njMkzZONSRpfYkD
	UPDaLcOJDZgvJKrYzXoyVRV3R/O6WBYKZuQrjz2cxphScJW0SQN0R5H70OoFKnfM
	hd8WEhftEF+rmwrdZXAPl6CjE7t/WeeoZLTH1rgBOLWw3Cx9GSbZJ0cDlL//CDXt
	LOPz+3W6qYWQ1YlgTnslJFWRQBd3X76z+jNveUHE276g+GWMULtynRISpRCKil8d
	bpSt37GaFjrhNs4LiPuOVw8C0b2iOVe/GoC0G1rDrxeM3qwX0aXKml5qAzp6q0Ku
	R8sUcA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqm1tj8hm-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 17:21:59 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b9b995a7dbso908265a91.0
        for <devicetree@vger.kernel.org>; Tue, 22 Dec 2026 09:21:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797960119; x=1798564919; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=OUGP5M7hD7ZcoJK/oeKMHSC5L8mzE5JvyOABC1cwfJ8zoLQVqZapR37sHAsaPy2rSn
         1uaMhpknsrgPrG0HfR9W3K41cV3SGv/JDAmDzSRVK+MVrW9rdC26TPH4Z9toIJ71su6e
         gJkejDQPYseYuned2jQmdy1miqN3BFk4Lbh+3MuYwLZHLad/lNGq5n/+mnRBXOAF8l+K
         8snFJ3MxeCUmd+X0kCtHZtfyQq5hh53ms/iTyjFFJtk7l1GE3vV6tqyM3oTWSpbd8N+B
         Ri01dsCcr5HCFNQR66LNiHlEqJuN+rv6oLo81tY1tn7dIqtkKNO58m6vjAy4wI1WAZ1j
         W/fg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797960119; x=1798564919;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=nqv7ElwVIXIuYmSRoNLymVpuS08HeTG0S5YLMVPwspE=;
        b=EZJyvzjT3jdQfDB/8E9QhcEXG5kTZy+PUjIE9JtKcxbkmKV/PfsKdc9StdWMMGExWp
         T07arjGbQL4CQqGZ/lBVHBf/2kicq0qgfyum4eBWnvq1zvfFbn3uxI3zg1ZQJ85PXqEY
         3vf+0+TUTloYe4NalXPYOrmlQ+a8nrHwqJHnxjVte6C8VS6qMN0KJXiQxU9rmxZuEtk3
         LTl82YPlZbJM7y/kkFhIlGIV2u3N40svZunqRtXuv5KdeP0Y/FaOKHg/x/eKbk3bzVXP
         4mdLsNWHm0DnGgDrj1Wzi2zZeKwD/MkchTvvdEceyd3I+Mk7aPCr776wo6sOZbWpgmBC
         vrKw==
X-Forwarded-Encrypted: i=1; AL+hErHXoOyfSeT8mLO/aZjbsEG3S5Fc/Wu05OCb+kwpWlqCEGQJ7sQ6FWVyqztiiHTnM69HlRu1rnA9jX7a@vger.kernel.org
X-Gm-Message-State: AB4q+uEswo9Px7YHaOXdiyw8wNGVnazji18SeRu3Ar0pGkI0z79rj/uH
	vIen2YtxomrENk73ca7laoPGTHPdMdqNsqFWyV2oQqmNBP/ReD1eAo2Fdx+aAPXEUFD7hcXSRel
	Y1rkQNMyw2NKGGWUN+LnAiJdH2sZvfZ/q+CFQFz+DsdSEvqcbkC6c2UcXtrKowBZp
X-Gm-Gg: AZFdTZc18FEhFjVyn9g+Sy5guUFSfy6Aq+tEIszdjo542FdxdLLyYBmuOwgTdATfyE4
	tCriYNwI1FFBwAUncKiYAOTbYIR+G8iXZuOITV0xAIHHqFcEKynzLrTzfsLTxIsCb4pRHxHKhL3
	wRrNLVN6FG/Q8yB0JeTQF15+l+fiO8ScTJhDHN82il+BM1A19TUifgiXCcD+JWa+sSaU7akYG2J
	dbL7D4iR2J5LA4HygjIngwfJUI4dw1CEONp+MqjgSjyUf5aR2S1rhzMq7sSiRVdF4cWcA7gD67O
	Zw00cR/MQXL5rezdfPV557jCODfpLi3SLeDyQmNb1+FjG+IRxFh8dpRYP7LJ0FcAhayw1NpBvKX
	XvBCN3u9uY4QKYc3vr8TllPPFVd3OQgXWvYyV/emeOfPZTmMT2uvGPDE+gWTUZIZ17Gu/ElK2Ab
	hewbbHdN0z/Ez2Wg==
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667118a91.6.1797960118781;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
X-Received: by 2002:a17:90b:2250:b0:3a8:337d:228a with SMTP id 98e67ed59e1d1-3bbbaeacbd8mr1667097a91.6.1797960118278;
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb6afbecfesm14187433a91.17.2026.12.22.09.21.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 09:21:58 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 22:49:54 +0530
Subject: [PATCH RFC net-next v2 08/11] dt-bindings: net: qcom,ethqos: Add
 Qualcomm Nord ETHQOS
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261222-qcom_xpcs_nord_emac-v2-8-8c0578d96f8a@oss.qualcomm.com>
References: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
In-Reply-To: <20261222-qcom_xpcs_nord_emac-v2-0-8c0578d96f8a@oss.qualcomm.com>
To: Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Jakub Kicinski <kuba@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Serge Semin <fancer.lancer@gmail.com>, Andrew Lunn <andrew@lunn.ch>,
        Heiner Kallweit <hkallweit1@gmail.com>,
        Russell King <linux@armlinux.org.uk>,
        Richard Cochran <richardcochran@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Alexandre Torgue <alexandre.torgue@foss.st.com>,
        Giuseppe Cavallaro <peppe.cavallaro@st.com>,
        Jose Abreu <joabreu@synopsys.com>,
        Maxime Chevallier <maxime.chevallier@bootlin.com>,
        Maxime Coquelin <mcoquelin.stm32@gmail.com>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>,
        Eric Dumazet <edumazet@kernel.org>, Heiko Stuebner <heiko@sntech.de>,
        Eric Dumazet <edumazet@kernel.org>
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-stm32@st-md-mailman.stormreply.com,
        linux-arm-kernel@lists.infradead.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>,
        Zhangfei Gao <zhangfei.gao@oss.qualcomm.com>,
        Jitendra Vegiraju <jitendra.vegiraju@broadcom.com>,
        linux-rockchip@lists.infradead.org,
        bcm-kernel-feedback-list@broadcom.com,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797960026; l=2969;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=+xUxPl2TmcXASr0+aXImOZlCS9ZSQHh+haNjcgacdEY=;
 b=JRvsqheffP/IMsKAijuG7JnVrRQO/1wbMYZs6g7Y0A3FTrv/d+L50zeo0O5iFrnSYdUE6Ngc5
 fmsgTqpmM7LCPwcLwF7e69+f8DMBfDZzMPmPThU/SDlylx+C+blOLYV
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX986lmRShorkS
 1Q4ROgwAFfTDnpzoHgUKH3Bp8Oen7dDeJsKrbRSYtKdVW3+PhZ7z5bV/dbhaDYYri9jo06LILaU
 E3WWNxI9/UDgu9NHizH2fzyuQPU5O0Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA1MyBTYWx0ZWRfX/QC9mftv2y1m
 psIGZf9eq8GqUwYZkCQEP8JFz/ePr9YCxISCGIW0Jgx46OucFIPnwFYtFPa80nnmVPLQ1WfmGTv
 gDXZBTgiqAy6ZpY4l95DRat/jtGWLGnulpm0QkfUkoZzqDhG2Iq2woi9XFkNGOBMCn37yiBDxQ5
 i55Jc13hj6ydonqVnwmYKaLcIHAdNI5AuskM937QfbNwHgMRSnBqC8sFUsaFj3tlgdnxpySeiFR
 hEAPQcHXi9+RsLsfuGkTdQoY17c2/EkPTfT2br6OTSSrA/63NbsHsT/pKLpzz8GSmesweynIez7
 C2F7nwH7TcNIiOkl8oHZU7JuKkB8ra83bzQc121PONkiLq+0pewiqwL1SSfFZpwt2I9Tps7sxja
 VMX13M9g9LkEAhhSuqrDM8ned6/JdQIoKss9hGHJ2iL78gyyEPhEWEwpWFq1O2WCeQgv+Ladt46
 ORobkfZ1h0MAYeiG0Tw==
X-Authority-Analysis: v=2.4 cv=FpuQbGrq c=1 sm=1 tr=0 ts=6b2ab1b7 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=6l9qC5-sOkY32VlyV3sA:9 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-GUID: hdnAoMOpxcwR40NH6DN3srmUoOMrSWPf
X-Proofpoint-ORIG-GUID: hdnAoMOpxcwR40NH6DN3srmUoOMrSWPf
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_05,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 phishscore=0 bulkscore=0 adultscore=0 malwarescore=0
 spamscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 suspectscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220053

Describe Nord with its own compatible, the common four-clock model using
phyaux, an external PCS, an Ethernet SerDes and a power domain.

Nord routes Ethernet DMA traffic through ten distinct SMMU stream IDs
per controller, which the board description enumerates separately.
Restrict supplied IOMMU lists to those ten entries while preserving the
one-entry limit on older Qualcomm integrations. Update the common
Synopsys compatible and TSO handling.

Nord ETHQOS is not backwards compatible with any existing IP, so add it
as a unique entry.

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
 .../devicetree/bindings/net/qcom,ethqos.yaml       | 28 +++++++++++++++++++++-
 .../devicetree/bindings/net/snps,dwmac.yaml        |  2 ++
 2 files changed, 29 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
index ef520f810577..03bbb7922d0f 100644
--- a/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
+++ b/Documentation/devicetree/bindings/net/qcom,ethqos.yaml
@@ -17,6 +17,30 @@ description:
 allOf:
   - $ref: snps,dwmac.yaml#
 
+  - if:
+      properties:
+        compatible:
+          const: qcom,nord-ethqos
+    then:
+      properties:
+        clock-names:
+          contains:
+            const: phyaux
+        phys:
+          maxItems: 1
+        iommus:
+          minItems: 10
+          maxItems: 10
+      required:
+        - pcs-handle
+        - phys
+        - phy-names
+        - power-domains
+    else:
+      properties:
+        iommus:
+          maxItems: 1
+
 properties:
   compatible:
     oneOf:
@@ -29,6 +53,7 @@ properties:
               - qcom,qcs8300-ethqos
           - const: qcom,sa8775p-ethqos
       - enum:
+          - qcom,nord-ethqos
           - qcom,qcs404-ethqos
           - qcom,sa8775p-ethqos
           - qcom,sc8280xp-ethqos
@@ -69,7 +94,8 @@ properties:
           - phyaux
 
   iommus:
-    maxItems: 1
+    minItems: 1
+    maxItems: 10
 
   dma-coherent: true
 
diff --git a/Documentation/devicetree/bindings/net/snps,dwmac.yaml b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
index 619c389d8838..15f7bc2405a6 100644
--- a/Documentation/devicetree/bindings/net/snps,dwmac.yaml
+++ b/Documentation/devicetree/bindings/net/snps,dwmac.yaml
@@ -72,6 +72,7 @@ properties:
         - loongson,ls7a-dwmac
         - nuvoton,ma35d1-dwmac
         - nxp,s32g2-dwmac
+        - qcom,nord-ethqos
         - qcom,qcs404-ethqos
         - qcom,sa8255p-ethqos
         - qcom,sa8775p-ethqos
@@ -566,6 +567,7 @@ allOf:
                 - ingenic,x1600-mac
                 - ingenic,x1830-mac
                 - ingenic,x2000-mac
+                - qcom,nord-ethqos
                 - qcom,qcs404-ethqos
                 - qcom,sa8255p-ethqos
                 - qcom,sa8775p-ethqos

-- 
2.34.1

