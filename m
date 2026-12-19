Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678861;
	b=vK/wY2p873wNDSgEEXR93K9PezOMTTlID161VN5mBuY2OP/PiY0waD9P58EyLVrOmzUR
	 6kVsM23oLO9u+GI2aEgJVyK6PimO6k4c5d64dGMaYwMPgoh1v6JQqlby3hCPdSFIPkvNB
	 Np0E7eCWhvp4u1YsG3hgvkvD5kMwyA5fm/gX6N61k3OgsB+oeNPe4z6vs12C8eFDuEZ4U
	 noHU5J3mB2TqRaXQ4PQ8nMiSRqxCtMvUdAl7hSULgweR4RzCsA22wWDSzDRh9vYgPoA/u
	 qF/SSGx8hCwYO9nnA++hhYDHYncre7ZShR4MIlh326tO0ISCgsPqB3P9S3EOni50rwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678861;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
	b=ESIbgqtBJqr93+KF+lCFt/4P2kx6I4q0LrcpbXPUNsJ+cURFpGuK1uKUAdOqUVj0g+aR
	 EzdocNwBPehe892WUl8mwp7KvZZfdsoXYMZscQrSb/hri80f2DgNNIlfPwqKT+VhcdhYr
	 Yd3Zk/Qd25BjnhIzyIQCsnm++KXZgnI8qS1y7Qr/kYCZsTSwZH6PFJZ3dLKpWPWIbMJ/O
	 +faZTsHilNpXqyBAt6jQuJoJlaIi79bXAIN3RF5dfl9AFqM76eLf9ZJ/wl0mSp7SaOeTb
	 Nf5zgApPUmsaHOwz4Q/z0vWhqBzJ+WVFOcb4yCd0ggfOv/ydqLfevTUfemLkteinW0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B907606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7B907606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Wy6M1fEn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JIqpWrGL
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u4xe954928
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=; b=Wy6M1fEnzO6XQeeI
	UZKotDxEgRVrwR730ydv1ytIM+yK0g1wEDnqrNWMCSnY/FtwOurUatWwoC7Q58Bq
	IxNWxJFM9uJoEfNyGRE4NdZcDaQhFSL41GAGYI/zfhFMsJzJRxeCQ2Uk0/v+ZfKA
	R/ZRFWhrfZPK+sy8eaPooZxMV4aO1tQJl1UqfKf6nMk6ElYow2z0oMTa2M9hxSPx
	ysVZ2nd/21nCcccrjDdaWsV0x4jWEzubc6L0ttATwjn0ObyBe5i1TbcSFq1rnce/
	NpqhL5vkWoWvGTdabkxqYqClB4NgjlAZobmbZ+Zall7CXrsxZrCnl2tuUJXph6a/
	TUm/nA==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrwau-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:19 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-93f2005ce21so532645085a.3
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:14:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678859; x=1798283659; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=JIqpWrGLgH3tQOHiWA1HiazlcN2+yxVYYdMNGkIK0+tXJvak63B399HwxMuXCqwsNk
         mqqXeQJc9CcsVxBafGOctelJj9NCZ5OiC2h8+BOBBVMO2cOBk1Eq7opigBS/cYDKZFek
         iuPNshhtoW5zvTSCX3Zcmsv8QdcD35CBwVS5OFZkJ28x4RdgDOkwqdiwvYWO3SJUf/t1
         76CAaSJFWzvq4hlqX5jpIzYKhu9jhqgJMXjwYAiWicwCiSrwF75QMNtOIu5LYA3hnBZI
         j2H4JzmOgzkGxJgPbz+DFGKWnzAKeisnpBxs/kyE9bTJ5TTza2iDT5cRLfkIgjRFe1pe
         HRgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678859; x=1798283659;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Ak3jAq+pk7pcIpnF7MBH1ONRGtkCCKcoGRLkDItjy7M=;
        b=vwVzoPtDMmt6XeFj/p9caFdLxF4ubAm3Ll/QLj3+mgsmz4BJ/z4LhrzNeWAUS5B+kI
         opgntNpP6Q5F2RQN5rdUtFtvoFVxs9qKkcpMDKORC24oI2rzM09qFWlFlfWJQNesCXAc
         Tw1IjjezkI5Oxa/v2KjsEXLWXkT69Q+f0UtOSP3ZKczoMGdBEBxs2dhjajJBdOyNUccU
         PjfXJK27AocvynIzfWQ9hFvZgf/BTOlEIeDD+XC8wgJnBPZYOUtb8JI/kVL1BrneIF5e
         hCyYyDDdEytJH8Qr2/j9eKb9dmg8x4KWoYUWMfZiFaQYC1xXzak/mLP5r35fW+9X3o9A
         /ewg==
X-Forwarded-Encrypted: i=1; AL+hErEk0cupitu7LmtcgZ4sYh4/OnYGBMiQ2BJS5rDmPiK6Yb7MPR6OgADlVEgaLurULx2Tge1DGKiORrcN@vger.kernel.org
X-Gm-Message-State: AB4q+uE69sFya7E1h/H+ASLE1biwh0kLl9EVk0mgfFQ2UbC5gM4D524F
	65bQyLkaiwslngjjWMzpETAM65XZQ0dsL7zjnVNfmNQWlD3KPMqRprSBcGdj4Lch/itpHYAHmT2
	rUtfBx08jnCEv5yC9Sa4g0jE9XoFa3CVnRCQCqk5R2pz6QrnCQeYrY3xrnufns53P
X-Gm-Gg: AZFdTZcuFSy1GYuiazxgdngdWmju477n5vQt50rTORlM1K6auOEsKaV3DrKCC+CXRWJ
	QZBMbdlwQj0RTka92DhL+zlPeuR5HGkb//49MMLgIDcRA4zwrdaYXTwutCx8tC/LarWKQ2pA3OR
	fV70PvigVbVXiw5+w7kCGnwBSPVIFxSn2HbopRrULtOhX9GEJjXuOVsO4GihdsgJNPeEiH2JvcF
	ChCbua3wHcCT+73cRcrtEdhg55gpvSFA8Yt3Ido8eW3W7GSwVdbsrM3jKFY42KNTKBxFAekuct7
	JkvUC8r135fm/EGwoo082sMHcBUuwbceXxMt2vb1JENAzPVVYlQCb9TwVEfjAVhT/C4ccJGcZpZ
	HO80mr4nKA5IKZZxmJNaBfnAtG9uf2R4skBulccqwBP9Uzb88IY9Js90a3xrSyC9GOrN+tOL0Kg
	tcoCMxejicKQKpVqNF1agIFhLIsecEswwLFMAzBkY7dwaUmCx45uwFndsxyk03Cb1mVIN/Zu5H
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227202285a.4.1797678858892;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
X-Received: by 2002:a05:620a:44d1:b0:94b:b2b5:4078 with SMTP id af79cd13be357-951da0ba37cmr227199885a.4.1797678858513;
        Sat, 19 Dec 2026 03:14:18 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:17 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Sat, 19 Dec 2026 13:14:00 +0200
Subject: [PATCH v2 5/9] dt-bindings: clock: qcom,mmcc: allow the CX power
 domain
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
Message-Id: <20261219-fix-8996-venus-v2-5-ad8a4f82ac14@oss.qualcomm.com>
References: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
In-Reply-To: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Stephen Boyd <sboyd@codeaurora.org>,
        Andy Gross <andy.gross@linaro.org>,
        Vikash Garodia <vikash.garodia@oss.qualcomm.com>,
        Dikshita Agarwal <dikshita.agarwal@oss.qualcomm.com>,
        Bryan O'Donoghue <bod@kernel.org>,
        Mauro Carvalho Chehab <mchehab@kernel.org>,
        Jeff Hugo <jeff.hugo@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Stanimir Varbanov <stanimir.varbanov@linaro.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, linux-media@vger.kernel.org,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1008;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=HiuJUJgMTYHjcMJ5cQTAo1xsoxIurNXP6AcmiYWBgSU=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb3zDBQieJHRz49EdRsvbt463uOFzC8ib2LE
 SlZiXML4qyJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9wAKCRCLPIo+Aiko
 1SfyB/wKW00ApZ4ZbdrkECpwLre4lH6vAZtzuoX/ThDf/9+9jFH84iJ163GNF5BkRpNPZuZeRbe
 uDGXvdVVWvD+SdzMzIMkKmNkrKCtXKkvuorHXIRcfr3TogYt3JDNAKLHbvwcV+WA51xO6jjgYB4
 Vr7bQh+H8PSMdrsXsu6P8jatQnRn4gwYRvjJshk2u+Pr5m0KgjXJlO3NlIKkvYof15yJTuyyMaY
 gBDyaw0eqC5wIKGC/ySNKetIVKh4K3f9Z+UMeEF+IUX57UlZKRRTGygKK1auVdHaKeBCmzqt8ib
 ObPkE5xis5NLJN/ZDJNxQycp9lFjQuSo9GW0D1VAWehK6Z2l
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: CGkMtY1lgnrlt7NjFIQP5Jc0hd1qJMgw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfXzyGImcMHO0zA
 PUL4iq+jJv+7M/5jRhw/v2BCyOOplc/3zoqbmSMjTy69jA27xAfWAe4AaMSn94DDCjk0OIpyztO
 u4Ci3zGr2vIjgOn7IJ8AOo1L0Hyv0Vo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX/P+VXoqjPity
 YEO4stvVadPuOJpfVPmZvmL1tqaNUO2EyJPUWWqz++WbjYe2UGn0X0LT/7J7qDKip5SiGDGuj+D
 4SNbhEoabG14A6GJn93/DhgW/QNZTN5hzhytKIarAdQavLM6CjZGf99y1y9kTLSuGR/GFea5GkX
 ZsgLKdAb50ijkHolqsA02l7tH5iaR+UuKN2Xazw/NXJGAKEdAaoUVVR/eUYLVxep+0w7sRiXhVG
 H+hu4ShQs0bEnNifXIg87sr7imGaQ5UPJ/pfLQRramNMBVZ04HuxBzS0XSrZ7KuvdUAxhfuU674
 7BMwigEjMPkk+Do3sbuG0dg5jciKDh1Gvu14J6aFc5GjmExBO6/CHzbskGdTM9wYi9dVRHQ3R+X
 K0KkdoYnJ6259lYjWBmMJ1GwCBq48pvSneOltIJ9aPnNsPLZ2RZAlaEHqDsdm291FitNrF8mnSd
 9hXUkmkM2FAggxGSgdw==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b26670b cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=EUspDBNiAAAA:8
 a=ye1-AQZY4pPdSs-6Yr8A:9 a=QEXdDO2ut3YA:10 a=ZXulRonScM0A:10
 a=PEH46H7Ffwr30OY-TuGO:22
X-Proofpoint-ORIG-GUID: CGkMtY1lgnrlt7NjFIQP5Jc0hd1qJMgw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

The multimedia clock controllers drive clocks whose rates need a matching
voltage corner on the CX rail. Allow them to reference that rail as their
power domain, so that the GDSCs they provide become subdomains of CX and
the performance states requested by the multimedia devices reach it.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/clock/qcom,mmcc.yaml | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
index 53ceec9673a8..d1d68e2cb6a6 100644
--- a/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
+++ b/Documentation/devicetree/bindings/clock/qcom,mmcc.yaml
@@ -42,6 +42,10 @@ properties:
     description:
       Regulator supply for the GPU_GX GDSC
 
+  power-domains:
+    items:
+      - description: CX power domain
+
 required:
   - compatible
   - '#power-domain-cells'

-- 
2.47.3

