Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796985836;
	b=DjM2DSI2in76PEEMEsni3gbhBzjc0sk4a8Q2MalVwXRsO4sOuIVq34SLU6s0J78nr2pQ
	 njLcdnUQWF8GWrHOZpHmBjChmdJKcAVQpfGVXvZ0tn2fjMRhr1WdnN4PUB9JU3F1ymlF+
	 TVUImhX0XtXwiY84KVFY7/3vLqm5ai4MgPIe35pBT7MI8YC3XFqXY5RHfRcbv93xiSKKW
	 NEq/NE9M+isSmJ+6kEyX/CjVMBfEkHsIvUQcDLtFFH6MvaqHWEXa1xpyYE1b4SdqWqBWs
	 zkIx2C+laA+t2otwC3S9G+vA9YyjwN5r/XFjJgSM49bPMGXr744LEAaI4J9Qqodpq7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796985836;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
	b=cmLPO23tQ9dhBwrfOPSwlsdnhmYduuea0K3KDLlYO3qojnX9aVZxeX9ACxkGvaYrePyA
	 UTvFxa2lGWQiTDX+Jkn7UbXlyWkBHUFNu+oe7Ymy3hiRTGQmYw27coUdJTJ8PyMqSVpRz
	 xlWQ/4zMIsyjiYCXU3SMp9EBcIo9PDRyaBAzrYo6mNs1/BO6CtjQtxFdX/UEu2MxA3c78
	 58lQ5YApYfEN19iUWywiLYOGSwJ2EkAnSvbBeZJnAuJP4+XZLakCSSJFwhfLssNUhCisl
	 g7jI7YmKD1Ltz1PzKwADwUTx+i4HTg+lSbgZOqalc0bolsd9lbassohzKdbNGcFXmkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWiXrM7x;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6EEDC606A31A
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6EEDC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=eT1PZQx3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWiXrM7x
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BB8pGZj1484056
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=; b=eT1PZQx3mJUoeJvM
	8BSWBcQmy1qSwxA3gWG2708lcbcbf27IKKsQB1Esrd9dEOfQfcLrwMa6bZmdRbyc
	ofit+djsUhsHLDDKmVWHc598dyDd5qNAiyQTzD16pnHc6RppHyx+fvyVo6AmRQG6
	lwQEkJN2VnfeWILlrBCEXIPk6RWF5Z1P7RbqptaJtyQpWjhbC+zLm5p8cCmHYBlt
	Ufb6pHf9CVRcGEoZ3WmZSRH8aQc/4056gK6AV+x9mbRteZgmAJwx96iuAG+dU6SJ
	AXmUplpCaIaudYHPxqMWPl2ssQ2TyXQJKqL77iH1drXAS2NwBdw+Hdc7UXllvc9r
	5GCbbg==
Received: from mail-pl1-f197.google.com (mail-pl1-f197.google.com [209.85.214.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgbukgwr4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 10:43:55 +0000 (GMT)
Received: by mail-pl1-f197.google.com with SMTP id d9443c01a7336-2f3fd180b58so11473905ad.0
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 02:43:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796985834; x=1797590634; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=UWiXrM7xFWxQVfID96mZuhSNHcdyQQTiDLgy8/gpCfPJJb1D0ZS8sScXDGeDtbGNYZ
         Ozh4B92CtES7O60q9TKFmSxzA+xyjoSjPF7AAX7oUj/Dljkk792lZkn5fEYkuSE1IVku
         c06scMGdINBqSmdQSNQCyMkNUvLVLe69mYq9lFFV38Ryl1sAmxAYvqDyhPkOPQwDq+eS
         LF/osYukXRiM+xeW2QMuQM2TklO/37ZgMu4V8coNsNERUdVLroaKIMWhVKd7UZqzzV7S
         Udnp1IqmXKxNdvY14SM3ER0ro9GcvxeuHiZQqHhYe2DReIJkj1oDMhiP3guriMYDPYNM
         24yg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796985834; x=1797590634;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=g3snk/XzQZzDsNIwjpQv5pA+x3XTIWMJEHIjCKK1/hg=;
        b=cRwBF6dV+9njgg8UShlQf0O9BYwyK2YCxQO1pgCcdzLoOfpwknT6OdsGHKG5mx+tzp
         hRIijGdgyj0VgxYncWG/7DhmfC2jUNdn0vG20IEdCSV3UxBHFZS2B+1V50zUJAJuJSFr
         hXO1Vizwad5+vUibiZb4NSgNntSa1+Sh1p2i/PHVkGwWVgxmb2p8i5SmGQ8xdq6pYKYJ
         nH/J7sOP+TFUi+qWY06jYXkcBjJUGZsianSu0PThOomJH5luD/PcyBHxTyIbNu0rbwsp
         wOtSG6mQlJT81OtuHYgkWM94/iaDh2ZL3EZpwxeirr84i8m+PoLWC6sdZDJ/YoJ5nVI9
         qxmg==
X-Forwarded-Encrypted: i=1; AL+hErHYUDFLxpYnoSNUzQVrPA82MPDa9GpK5mg4wsGsNJr6KxuL1zuIOUH3S7a70xh1YozH7QzuxXafFyTA@vger.kernel.org
X-Gm-Message-State: AB4q+uEstu5ftD/3cEiUlUE/LeEqJ5JQKoTe2QPlb9cOsi9gA86nol3h
	lIDnYUb33E4Qs3UYPVdEQ9bhLtcCi79wne/Mm3ozOXAT3hNpxNB9Tf3STiCAJpHLEPxqOLNV6RO
	d1KrsA4mrzDZLmR0PxNxky+giIzlzy3xqz7d7khMcd+EeMviSS0BTTBq2aWxaEB/c
X-Gm-Gg: AZFdTZfcoBLVhdtXw8aDxK40LZ7Ed6pCEhWkT+NFV6HIKM8I3YcWj7D3XZZtzE1SxI6
	xMU7l6qTu7AM4nirt5GGSiPl2bIu27bZUlkq7EU13aXfGjOIlWI3y4A4q40d29+KVmCOrDIz/6a
	TnVBESBHoVlqlWaVr2VpC3uBebfNNOACkcN/azLYEnPAWyZUC2PQRDpMdSp0dxEBcLP6STsHCwX
	hnoMgT2okRI23EvWqVyjCY21V6c31KGCojgegSCrpUw/ec9D/buwoVIQ+bF2C3xEfioSuHK8OnU
	55l/awPgwSieew0p3NCfTTzmpJN13BNBhUSnW1vvdJzT6iF2oMpSHgzNEmOIQx5Mb4AWt62xSKT
	ZbuGRn0B1hC76A1Zn1sfAx1IlgOAUVtd72UalCMsZkhDhuRHtmyfOThb7Q89HpUFvzLYDAosKYu
	HIjdfja6RoMJiy1SUiIg==
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25374165ad.49.1796985834567;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
X-Received: by 2002:a17:903:3848:b0:2f1:1e93:9f23 with SMTP id d9443c01a7336-2f47ba110bcmr25373865ad.49.1796985834051;
        Fri, 11 Dec 2026 02:43:54 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9ab420sm14648575ad.61.2026.12.11.02.43.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 02:43:53 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 11 Dec 2026 16:13:14 +0530
Subject: [PATCH v4 1/2] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
 for SA8797P PCIe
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
Message-Id: <20261211-nord-pcie-fw-dt-v4-1-f32bd46fb9dd@oss.qualcomm.com>
References: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
In-Reply-To: <20261211-nord-pcie-fw-dt-v4-0-f32bd46fb9dd@oss.qualcomm.com>
To: Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?utf-8?q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-pci@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org,
        Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>,
        Rama Krishna <rama.krishna@oss.qualcomm.com>,
        Nitesh Gupta <nitesh.gupta@oss.qualcomm.com>,
        Ayiluri Naga Rashmi <ayiluri.rashmi@oss.qualcomm.com>,
        Krishna Chaitanya Chundru <krishna.chundru@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796985823; l=1980;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=AIOaMmOJKWn24CAm4okAA2ZNknM5f77z85Fryyv96wo=;
 b=xAtXKvDHwo4Q0czKzyI6kNVdNxew/65yUc8InZvza3WnPfjziqdksqr9jU8hXkGExNg5eXozi
 XHY/+kOVT75DmAJKLPdC2X3zF1j/E9XxjRQDxQTWubLyICOcBXxDc85
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Proofpoint-GUID: gf1LenS0p9e3bDZ8mgycfiW-cd_s2dCz
X-Proofpoint-ORIG-GUID: gf1LenS0p9e3bDZ8mgycfiW-cd_s2dCz
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX53ieSuvdJZl9
 ecwzy0qBnw3Dx6xNi1O42L9wG93rkuiDbrZkUY2TpHtwbfOhbk2soX6689TiZXnnhI3Y10frXS6
 tCDkYtbDDVILD4mV9gZH/vAdWuuCBPDv9eXt43wk1ZR3TNCTwT7x+yyp2CGx6qtVXtarU5pigfG
 Cpm/6bM5WuAPfgqPVpKq1FapfyjW/KnjZRCYpmxvRYTqFMXCQRDlc6VfGliwjp4qYJyC9rhEuyt
 QfyMxJ1nWWojraVEjvK6P+qo5ggfk5FaCIBDRImO48wB+ocItt88CaS3ecyD4jgsKXqKfhb5JcU
 o2RDzR2AtZ60MfUGOTkq6rBXN7HcSJkvjX9i5sSmE/JikuwHYEa0sILjzDWGAervRUY2It2Mg59
 qz6uq3vyCz/HSiv9J1Z1M1hh8oCuTajT/lf7dfbPiPOIGe8vk5y91+854VTKUTshnmtQqKe1K7a
 dCNz2pnN0yLntrjC+3g==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjExMDA0MiBTYWx0ZWRfX/TmpaGpbfKsF
 cvwAs/4prrS+Rzlkznn89bfLN6LePyT54i/QTU+8bd909c7SYL4LR1/b8J2plBITeP1rdWxNTYS
 fhmiRIvPKwVxDay3BQvCFgM/f2qoYq0=
X-Authority-Analysis: v=2.4 cv=BNgmP1QG c=1 sm=1 tr=0 ts=6b1bd3eb cx=c_pps
 a=cmESyDAEBpBGqyK7t0alAg==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=EUspDBNiAAAA:8 a=pd0W6xRISBH4gPkmY2YA:9 a=QEXdDO2ut3YA:10
 a=1OuFwYUASf3TG4hYMiVC:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_03,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 priorityscore=1501 adultscore=0 spamscore=0
 lowpriorityscore=0 malwarescore=0 clxscore=1015 bulkscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612110042

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Allow an optional ninth "global" interrupt in addition to the existing
MSI interrupts.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 .../devicetree/bindings/pci/qcom,pcie-sa8255p.yaml        | 15 +++++++++++----
 1 file changed, 11 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index 1f2d098b8638..36209aaedd31 100644
--- a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
+++ b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
@@ -16,7 +16,12 @@ description:
 
 properties:
   compatible:
-    const: qcom,pcie-sa8255p
+    oneOf:
+      - const: qcom,pcie-sa8255p
+      - items:
+          - enum:
+              - qcom,pcie-sa8797p
+          - const: qcom,pcie-sa8255p
 
   reg:
     description:
@@ -30,15 +35,16 @@ properties:
     description:
       As described in IEEE Std 1275-1994, but must provide at least a
       definition of non-prefetchable memory. One or both of prefetchable Memory
-      may also be provided.
+      and IO Space may also be provided.
     minItems: 1
-    maxItems: 2
+    maxItems: 3
 
   interrupts:
     minItems: 8
-    maxItems: 8
+    maxItems: 9
 
   interrupt-names:
+    minItems: 8
     items:
       - const: msi0
       - const: msi1
@@ -48,6 +54,7 @@ properties:
       - const: msi5
       - const: msi6
       - const: msi7
+      - const: global
 
   power-domains:
     maxItems: 1

-- 
2.43.0

