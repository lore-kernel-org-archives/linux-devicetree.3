Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608602;
	b=fmyGc8r41AWV4Y+sAuN23+sQsv1xLbwUsdBTjANhllBqc+m77BuHIskVLusaR//8j43V
	 fCFypYe25aenD2nSsytu+luZZltpNGJn/KueXbiV5lzKGnEig2o+NTMNOK63P2oASMRrt
	 z6KLO0JuziL2znQPJ60JWpGcLVoQHGcVb/K8IlmRjq5vDAEAEmqEFtwRCTQaXR4zvhr6R
	 XmS6edAwOgaHb14zBxHdRSQhIZgC+S61RJbKzkZc2YLrX0zCiQ3YjVLIuvupE15z3WG6L
	 L7lU6zGBz/OqVavDYisYrPGIUSU4MmJPB3Ecm1SUyiPr1UZ0BkxN90MmvFxMR2G0E3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608602;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
	b=IRM1xslRyisOaxHFugBKFxrmu1SE40lhSgM8shTCCHAEBQ6mbqNiiM+GIjy5xTAOqOcR
	 CQlZRG2QpZ982qO6Zb3tV0W0rWtTybH/sejY18kme9aOjIN2/teoqYtzfElzd8nyF+0ia
	 hwrcHx/vzhudl9I1MZzl4VXLbdjdoJd4v0vos0prIObHtvzyH7cpPu/fTd8qLFgV12jZd
	 znwRfLlFIe/ZfL+MDCerA3VJ7f9pejeqeityckmCGb+QxMktLObqlvHcCoxVBQBxD/YCx
	 MkorAXtCWq3D7Ez/rWofG2o7lLjnYr57bZ2PjS72mKUT+9j0eBB8fbBmdq0l/fGeVlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E6B5606A32D
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E6B5606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WSLLDZ4r;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ds6fT+wS
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BIEbpH8576230
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:21 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=; b=WSLLDZ4rXJV74ZUc
	H/6W9RhyJBNLRnju8RX348bTcdqBY8uMFW6rQPPZKkdVjg2yruconlPVSeOgHdNM
	0NaStavIbxImot+v69y4LJS0VjiIsDOtQhczGbaD81x/IKn6i8CJU7SnVC//IjTP
	xk9zUOhBySgMJvGztRuD5fq9FjUfjiAvwi1O8ZqmIUV1UrmMARbsV3So386v40q6
	qRY78l6c8qXUIAmyIdLXlcQAcRsV+nOT7fnbfbTcsHf89XM1RAfBYWjSLAP+yMc8
	hTTUeydy9AfoSiG2nHkrkPOV5YvWrthwrF05jgm6zwvojjN4jHST3Uzbq05Hyo0a
	W4sJOw==
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com [209.85.210.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jn50e0nh5-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 15:43:20 +0000 (GMT)
Received: by mail-pf1-f197.google.com with SMTP id d2e1a72fcca58-8e263eb939aso2932921b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 07:43:20 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797608600; x=1798213400; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=ds6fT+wSuLhIRQ1OqhF5seQpkBGvHJ7a9tG79HKwit1OH2LUN2DbATI8omF2B10Zh2
         U3/EwkHQoRC08yD0HtIECkEbwMFWze47pQY1WTIUgHUeZAjCqSphF5GHRL4mQfgBjGFf
         +PsSduXqi1nRtBN7AN65QutxSKb9zRTMUTYhFuKtlpwguaN3jUVGwgRUGc+yL/bPhcLQ
         L4XwEzRLEhPeXhpORCsDEBOlzAz9Ol7DOIxLEVcEl69vBm9hFwydbpMtKSVWHOmGgMHG
         EuUBB84QbPYoMk+rluNOipzEAHvvye8AkVOp0JR96zB1SyHh7VlgWTo+GyKnIX9YHndO
         1MDA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797608600; x=1798213400;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Dp7ObHWFcHL+ErvIpdjR1aDPlbalR6IyTBww4V+Sbhk=;
        b=O/JOGDWBQMJQ7/7TUsVhJ6g50gwFK+jqSMlhCNzNMppJcT/fQrbBwMwOY+zgHRtTvc
         DDAO5IaToJSc26p9IRTe3UiPGt4FFh9xW2b9r5Fl0pMEPyqx6VZCjxp+r7ZYQrb8bOx5
         /fF0sjcKELPxyVh2W/+n9F6DufEYNiT3OpVACGdYWUSmiq6c/+LAgOh5PegP8XZ1YWkr
         k+bNm/9C80tStfzFAs+g1MKoyvZ0HTeiK8dqiB3kmgzpH9Jdob9Z7Ld5eN6t52bunRZF
         BKjY4p5Uq9KGHTFzjTNVTrHKRs5fjK6YtCNctgK+ykPIUHo5p9YCePOUDQBFymw0HquZ
         O3Ug==
X-Forwarded-Encrypted: i=1; AL+hErFN50FsM77EBxmiGiUHc3mbNV76132R/wOxNd3tx4xQM8nWMl3xurY/As6WCmxD2N1FcXVNHxOGOX7f@vger.kernel.org
X-Gm-Message-State: AB4q+uFp46x+2MrXOssU3OoR5wMHl9MVfiCQcudiGKMLACMwL/M/cRpw
	lPLKFrvp1LJpqMOoUVdfJaHwv0P3Fg0LcXcFN1CXqrRIIWn7ZB8l/oi9tkYyluw7UaFGDmkJeCQ
	sdB+NeLADdiEWqLlSbmCiWWHKcjN2Ac6MNOmg+xUSreiGuPPZrJIW38/24SkVf9M+
X-Gm-Gg: AZFdTZdltgath0VrilFoCPGfTXzlbq6XwaVLr9XpPYWwkcU+72NKNxI8+6dUD7wYPnW
	hVRgNikVvg1SkL+ty/2Y3wsWjzRY54o/CLbxVJqY/K98j5hANJ/p8tdfiCRouVI2lvAbW6AYT7I
	41T4hfy/dbd/8v/x1+28leR7YPeLZD0KeUY4ILHXC3i47hjQ74MU51JgxbsD4zYEqiupbijckQl
	eTRi8Ese91dlJh5ozz4zOOZzLphQtA78EOie0jFmUZuhlmu9BOYLP2AZZ3CcRgODQculI1IywH0
	KVhMeyv4Fo5OnMXaDKYscasE6Bapst36Nii8oa1CRrNpN/v84WvYMAxAUdqAKhwBanJ/BhItexh
	X0ypANJPiTH0fLsNbf0PzLBHI5ees3GQMbSkbMh+7eddnAbo05U69bIPciCvXvnCZ/4jKYaEKk7
	OoFmqtQmNfmT4cTRV4Sw==
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541280b3a.57.1797608600097;
        Fri, 18 Dec 2026 07:43:20 -0800 (PST)
X-Received: by 2002:a05:6a00:6c9f:b0:8f2:280c:6b6e with SMTP id d2e1a72fcca58-8f22c5f24c4mr2541246b3a.57.1797608599576;
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
Received: from hu-msarkar-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7608c0b2sm11012414b3a.4.2026.12.18.07.43.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 07:43:19 -0800 (PST)
From: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
Date: Fri, 18 Dec 2026 21:13:01 +0530
Subject: [PATCH v5 2/3] dt-bindings: PCI: qcom,pcie-sa8255p: Add compatible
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
Message-Id: <20261218-nord-pcie-fw-dt-v5-2-972d331ef5c5@oss.qualcomm.com>
References: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
In-Reply-To: <20261218-nord-pcie-fw-dt-v5-0-972d331ef5c5@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797608583; l=1589;
 i=mrinmay.sarkar@oss.qualcomm.com; s=20250423; h=from:subject:message-id;
 bh=ojbo+iW4XyJp1oKU3lwonANWtWccVSnelPtNy7DTLm8=;
 b=/fO+NZvtjoUX/2QGVovBbaJbqB7mwdTosxecGgArNuzomQYznqjmsqJGeJkIOGmtOgH++02FL
 mBBWh39zQSZAbNKY1t1YiKHgFQISuzlVomK6+gOnHd0erbtza/l6z6u
X-Developer-Key: i=mrinmay.sarkar@oss.qualcomm.com; a=ed25519;
 pk=5D8s0BEkJAotPyAnJ6/qmJBFhCjti/zUi2OMYoferv4=
X-Authority-Analysis: v=2.4 cv=DbaCOftW c=1 sm=1 tr=0 ts=6b255498 cx=c_pps
 a=rEQLjTOiSrHUhVqRoksmgQ==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=Zj0FbP3PS4Sgrxg8IU8A:9 a=QEXdDO2ut3YA:10
 a=2VI0MkxyNR6bbpdq8BZq:22
X-Proofpoint-GUID: XOGyGEw_D7iZs915ny5KUFUhXiI3j2L4
X-Proofpoint-ORIG-GUID: XOGyGEw_D7iZs915ny5KUFUhXiI3j2L4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfXyeNKKLBmQjvL
 9Ru6oaC4Pj87aXP54//0qbbnpVJEIVckBZ1rVKbhh2MDoGBSJE51VSjG+vsiHL1gQoialqg3vsM
 XjYHCdjqlvVZt/3p9Cx16Ntb7JEZS4VDHv4EpirurBucd49g6zchZFgUvgkStFz0kl0wyYm4ftR
 JF5RSLZAAuSdzWGi6XTE9JM/D9Os7lrXtQFF5g4L/hfiDvkqjZLAViU0hlPoPhApwAeI78Ma4rD
 RqL9z40yuOuHzG7OQgt/kNrpLajpVFU/S07ir+Hie0U9s9aOe8TU+x6AnkdgCg57fID1IXXYICW
 vsaZlZ20XLnAtG/6b1zG0JVtl9cYQpZYCZ/rSpWPcNgGVov8WzXVFZR1nD+QJXpW6v2M27uGMYd
 BvOo+gG8gWaD+uLYxh1R3oQ3g9uN0CIKl6tAcHHadJYWOrnM9Xw1wSbaHo5gwTISP+R6CGn+D0/
 PdP5hoRM9mpUXJNAokg==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA2MiBTYWx0ZWRfX9wiKOyobX1Id
 CSucStp3IiPp3Ha6iLrgR0A6w0GeJV8KIxFsOESBYPLpiWiWWnv2ITFiWwMGhuDDObAA/unh9WG
 QW+tpEqup+eLzcbllKqIX+Su5PwwRNw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 suspectscore=0 phishscore=0 bulkscore=0
 priorityscore=1501 impostorscore=0 spamscore=0 lowpriorityscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180062

SA8797P is the automotive variant of the Nord SoC. Its PCIe root
complex is compatible with the SA8255P PCIe controller, so add
"qcom,pcie-sa8797p" with "qcom,pcie-sa8255p" as a fallback compatible
and reuse the existing binding.

Allow up to three "ranges" entries to accommodate configurations that
expose an I/O window in addition to the non-prefetchable and
prefetchable memory windows.

Signed-off-by: Mrinmay Sarkar <mrinmay.sarkar@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml b/Documentation/devicetree/bindings/pci/qcom,pcie-sa8255p.yaml
index fb99741a1e88..36209aaedd31 100644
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
@@ -30,9 +35,9 @@ properties:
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

-- 
2.43.0

