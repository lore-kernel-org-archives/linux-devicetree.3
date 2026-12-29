Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798548104;
	b=NUjH1p90eh/5QOrY150H/mLUrwc+EHV3yRVOR6XZkzY1GxCqhk2yeqBjkU2vjH4fDlcM
	 z7sQbz6lplwgZHQGwZJnrAhPvASr6N66SIUFgrF4QMw4F5fRCp6qzAA/q8DBRVWyghjjn
	 HA9B0dQ0+NqTLnq+nqZGYGxcDRg+T9RPjWdcVMNb87a/fAt6uv666sbZb93vzE5XvNxxN
	 TVpESZUqxSXsDjNehyBsDxr5kkQeNThrI1FYJVbQnTdTfzOz2At02jrEL156tPoOOnwfH
	 ov4kE9N5nrrgYw7je1A20m1NU0aVVuHPIxl1UlbihwkwGhQOpMElk4eyOTYhtpqLRbg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798548104;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
	b=kP6U6PaVm7XEbKVFgvoPGObH8/hA0oEsqZOaF7EFTxHp6F8//upY1KgoHLGWw1sJmO8u
	 oMR5JGo4dcK6aNUjoVczmNItZpQbBb0GIDgaXUoyBu4nVbTRQ7tu0wg7llkxk0YmTAW2R
	 U9NvfB+eGcv4o9gLc44Tf7TTebBwQaZIbj8YXdkwrF6Sn7icQH7G77WVJpEBiE4xREtMk
	 BHlVMw5uE9eJ6Zu15RIn0fQooyoosi5xGkWlNmYqrnu9ul49E6QsFTdbfbTWP4QyLTtaH
	 cwRtk5UdVLiGIgo0X1HxPx3k10zqjM7z4jIH9T/Bcto3wm6/vEqZMKIiR0lYDzpuA+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 014D4606A330
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 014D4606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=BfzfNchD;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Iz5XJByv
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTBkZkv834487
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=; b=BfzfNchDEyPqqnrb
	X78LZ4PVTJVzKfakNZcWYkrwAuQmFFxUKC5Wa6R7FqLS32rcZHmiV5dbXlIX+Vwz
	yBZ6mG0UtdPYeYFH9OFjJ09y4S1fdA74JDI3g3jI+Mz2cIK1CnEyyWj1JoDP+rrC
	lW1gH1KDCpOaMAEwCo32MR2rc7kdi9m+aGa6QuUv1GWNgcs0oDqrGVgJgZ8BR4sN
	DqLlZ/Ksf3BiurPAOy3QUJ61ETGz8y0bfNaKN9wwj89aeNUTvxt76atw0cIfwpnk
	WF/SdCaxzInaDTENfMkgBumcDLsW8Pi45Z7Ox9DCEyOwMFOud56TtY057bTaEEQK
	HnphIw==
Received: from mail-pf1-f198.google.com (mail-pf1-f198.google.com [209.85.210.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs2xck-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 12:41:42 +0000 (GMT)
Received: by mail-pf1-f198.google.com with SMTP id d2e1a72fcca58-8f238eedbceso5269669b3a.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 04:41:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798548102; x=1799152902; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=Iz5XJByvOLPl7WsPqkQ362wVxfxug8Tx9dVAkDd8VAKnJWVhvL7Ym46dp51dtf7xVB
         UmlwiXltjgJTfagL0VqRbcAA+mXDQOAa9u0LuiVD73AA2+pLbDQpxS3Qt3LT7i1lRs0q
         ZnvAiA+3Md3Q1sJMZDFba//s8QUBQwWudKQRFTBkNQs11KNCsvOw4/lONiM6Ub16XALR
         gPVsKXY/tTgrJ5N5TYnCP2nZfsIm/4U9Xmw2qBv0yU8OphjxG79E+U0odIqsfvTAMbIJ
         yiT+5Uges2TpQ4Cg3DlZ36EXTnwxcv4HJhbPs3wVgOgYytyRHPu2h+6Rfkoqwb6i9utg
         dHYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798548102; x=1799152902;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xWpdnCbDlfId+DomQ0stUlhRgf47NoAtm8Y8njDHkeU=;
        b=GotoMNaGo6j5GzZ21AiVmKeN17SZaExrP/r0NMSypK0/6KuHPzEc4dkooiNegsMiJN
         X3ffkzZcMOc/rpaJq79BTsRqDWJtbBtWEQYJBDKaT/yS5CcpOyy5jHczaqUgdLvxm8Ow
         OK24OfUW1rHsQU9JQuG9+Q0RE3+2wimbMVOW3YG4h5PnXJfuNbVIGjYp+JZNAjqQKGen
         16UfNmUPEtJrpBStOHOAux+trhNSmA4o0Af9dfVud16KQjrOgpcyhFtFVGi1tZwXSYfc
         4g9Gyr765VwYGi0nTaH+yT5qgLhpU0HkTbvoDszJDPucSguOd0rbIPbnZKoFqDWNNtFY
         17WA==
X-Forwarded-Encrypted: i=1; AL+hErGCf42ZNBADi9miyeZXQxnJV7HlZBE6YSHfdaMSyulx4FGt1RzT7igWkNHBrg0YJMEbLmTmK3JmXQVq@vger.kernel.org
X-Gm-Message-State: AB4q+uGssEInonwjdxS/mdFBqM0tMHdLJholr032x3PaNUGoVcN3tdoH
	zQUE36qBMPKLG5nkqILrn/ItDHA5OToXxUSmQ73FShf9Wcdt7DD+t7gTGQI7Ov3vxB1XyzMxa+/
	LYOcqbRsl0qAsa9lSblpFAESt4HX1Br5l/IVY6hp5FpR9MeZCBMyG+at3qcERKryN
X-Gm-Gg: AZFdTZcBpNBCrauPTStHS5xHhnjzOlAVH9TeMICiPFPnGaVh6coEj9Ret0swy5NJkPs
	BxgA+A6IYImjuEZW7TFV6AbaRa78/+rYcRUH5sFUAlTY1aNE05qds/Wlwp3xj+SO4CfD4T9VtSN
	yyCwNYkISDj/tZlQswn39IvqI8sdffKVSjmhizPBOt8iVz4adGiCjhPCheLh3lVsL+P2V/izuuP
	UA9wsNOi05aSAnjF1bvav2XZNClXdKVVC+WMxjlaOcuLKTaedt/BoGKkq9Me8E03HTf9HJlnkiu
	Lpgp8oe6Ji5VWHuwM5QOWjN6dIIAi4q71EFKktWWTaxx+ZCwFEOPmZ8e36i7J49s9hs3f90OIF6
	+idHfBIEGPK72b1CVUQP6YHkzB6e9czYCHZfLTRx5rVpouBThk8mVYtsZpdNr+lICeCskDkfP9f
	nBDP3Kcf7cDk5RPA==
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981264a91.47.1798548102181;
        Tue, 29 Dec 2026 04:41:42 -0800 (PST)
X-Received: by 2002:a17:90b:5109:b0:3b3:c04e:4b61 with SMTP id 98e67ed59e1d1-3bbbb7c5becmr17981244a91.47.1798548101689;
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
Received: from hu-kamalw-hyd.qualcomm.com ([202.46.22.19])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bbe762eb75sm16062134a91.3.2026.12.29.04.41.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:41:41 -0800 (PST)
From: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 18:11:25 +0530
Subject: [PATCH v10 1/8] dt-bindings: mfd: pm8008: Add qcom,pm8010-i2c
 compatible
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
Message-Id: <20261229-pm8010_i2c_support-v10-1-8aa52effc7c0@oss.qualcomm.com>
References: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
In-Reply-To: <20261229-pm8010_i2c_support-v10-0-8aa52effc7c0@oss.qualcomm.com>
To: Lee Jones <lee@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Guru Das Srinagesh <linux@gurudas.dev>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, mfd@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798548089; l=1210;
 i=kamal.wadhwa@oss.qualcomm.com; s=20260406; h=from:subject:message-id;
 bh=q9JvT+JIqK3fZWs4DQuGy8M9AU/9c4DPtcBX1hOvl1o=;
 b=aqEIBxHPMzkQUaJWjJ6SpxDr+aIgOTav13bZsFWE6lxi6Y3Dp7U7DaS/ziHKHZzWW9ECGgBJh
 QQP1qC02ctvCboSDR8bKUz68rdXs6Z5FbK/1A6HsLzdbJBd9ql8ZRJz
X-Developer-Key: i=kamal.wadhwa@oss.qualcomm.com; a=ed25519;
 pk=ylH1NxUZkBpYsmww89g6zVxpS0q8qthtzcORkYxn/Ag=
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXzjZIR2csMZER
 m/3lgPNT6aR+u9ipmziKhIhTqx1E6twU1MpUcy6SfEv0Fp6mzB/1CEmmaTBIcesfGMwf5Ma7eXc
 my8Fnh+2Pb+91Mo82mbKAHWmdtFQ9eE=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDA1MCBTYWx0ZWRfXyA4+HlUT0K4Z
 sZHAlSWbZdmQh4ux9stGeTmWAsMpOMACMCqC14m5hjeggu3DrXxKttA4F8eLiWvZDyBJH9/j4lQ
 Sb3zyloX1WRLyj4z3b2lvpwQRAUBOF/l3knZRlqPK27+uH1/MSIHRtQWyo/dIHpmYcExNR/nG6g
 4UliRUDKdDwAR4Q/ktEMNkdxwABYWYIqsMHapQKOMNk7GIwzpznYqeM3Df7JSQ7F6tT8dZDHAhT
 suNgXjXSLq9lyebrGIKRfB+X29eWjyw29opCcdwww8I7X4u+dGhguKGqlS7MuFnVy+LQmkJrzbW
 7AMPshF1r5DeoWJVSqMsnO7niCawH+h53mP6xuAcGsY4jwdpu3KO3lSK/lClxKAylRJJ3sFv35t
 1zjXR2DLYa0D2x3b2p1zeCPFMWzqqmrVi+mK4113AOMHRE+G9MDxFr95JG8xrQ9nxLkOx/SbQAP
 VeLRsKgjfNZHhJeUSXA==
X-Proofpoint-GUID: 6zQGD2OuvX0jqBcgQ4RrbJI2O_FVNcBZ
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b33aa86 cx=c_pps
 a=m5Vt/hrsBiPMCU0y4gIsQw==:117 a=fChuTYTh2wq5r3m49p7fHw==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=a7mYcPY1mUh1UVlms3QA:9 a=QEXdDO2ut3YA:10
 a=IoOABgeZipijB_acs4fv:22
X-Proofpoint-ORIG-GUID: 6zQGD2OuvX0jqBcgQ4RrbJI2O_FVNcBZ
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290050

From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

The PM8010 can communicate over both SPMI and I2C, based on whether
GPIO1 is pulled high or low respectively. Since the qcom,pm8010
compatible is already taken in the SPMI PMIC bindings and that set of
properties is heavily tailored towards SPMI, introduce a secondary
compatible to handle the I2C case.

Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Acked-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Guru Das Srinagesh <linux@gurudas.dev>
Signed-off-by: Jishnu Prakash <jishnu.prakash@oss.qualcomm.com>
Signed-off-by: Kamal Wadhwa <kamal.wadhwa@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml | 4 +++-
 1 file changed, 3 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
index 0c6e1870db1d..2701aa755f31 100644
--- a/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
+++ b/Documentation/devicetree/bindings/mfd/qcom,pm8008.yaml
@@ -16,7 +16,9 @@ description: |
 
 properties:
   compatible:
-    const: qcom,pm8008
+    enum:
+      - qcom,pm8008
+      - qcom,pm8010-i2c
 
   reg:
     maxItems: 1

-- 
2.43.0

