Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796383892;
	b=KkuMXdrRhXV6pFdgP+P90JnBND/q7slioobzbPDjBnVWfx7IA10c+ecMfqD9quusZHZE
	 51GhR7xyIuKwnZkwrvPnt9tORk7sTNbiu+cuwlNPcdXHp17Zrdjdaz9nrfn2tGqymRSkl
	 X/8PhFkukVS79c4kzmBA21TzrvTgd2McXGL4SJtZCFjPTdbU6fG2xtAw5Vou21JVaG9WP
	 p/0GdjijUW23SW1BlAe/Tx8UQqqQYzA49EXcsJEpWxuxaFpmGECFxmuJMPh9Ew7bAs3Tt
	 WSd1fR6sq1zbziTPI2gIWVl96wMgs3eWTBQvibKOpe23JJvQMnTdxbOnFkViWdQQI6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796383892;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
	b=RHWbq12yZb0DXxPCX/Jj+oKzKEcreNYooFS6WHcM1o58b6elI8Z0lPjs0Nosspw6zVi0
	 7XVoO/pGm5pzqIS118ILRtSKHFsNl1IY+XjXCKEQoB2xqyN7MCi5VyoAo1fI6Z65MI4z3
	 r18SH9dFTJWiZE6lLWhbaB/7yqmz5WFr80sZTboY59sRP48gbR4UZOmTuoYNxRQeFxil5
	 dHob9wCad4F2tq33/haUmiEBOGNEkHfmRht+HQwmEj35TAgQKUfvwdDnImbh77s/6tsRL
	 NmH42mhEDudoMXw0pr1RvDvCy7Gk0mMBdViJ1+lRaJ7WdkBwZkSQH8DTMajcF3naK5Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="OJXD/nsR";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B221E606A69A
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 11:31:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B221E606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B7keVwQe;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=OJXD/nsR
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4BIOgD3558003
	for <devicetree@vger.kernel.org>; Fri, 4 Dec 2026 11:31:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:in-reply-to:message-id
	:mime-version:references:subject:to; s=qcppdkim1; bh=sdHfAwVsSM3
	RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=; b=B7keVwQeBQ6DmPKpDIOc2r8HzMN
	qrjdwK0y0F5zBUHnH4qrHg6gA0yID1PXIxu8ne3GG1p5mS2OWra2dlkciX+kq51Q
	MPInGCU4/Q3n77E0fOlUdQVs1q4eAH0Z25LIGJkoUQ0e+LAunxi9WhFxSPwYK+O0
	B+xgXczE4Vm14fRsz4QaAL/+4JHqkLX7nXBJ0gPTR59K39W2KSlMWUhapak5Sd/X
	O47fQ/A0XSYVZvNjq5PlsjFq04gCrTySB56lyquAztjt621WaqMrbffLKLADCl6X
	dzBbTpWiMfdta95IzzQ01Z8ePy02toE0dYlIEgQml2jUmP9AnULkx5q2jBw==
Received: from mail-qk1-f197.google.com (mail-qk1-f197.google.com [209.85.222.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jbq7s14bn-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 11:31:30 +0000 (GMT)
Received: by mail-qk1-f197.google.com with SMTP id af79cd13be357-949dc497896so87958385a.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 03:31:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796383890; x=1796988690; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=OJXD/nsRcGdb/vmCprThfey6zzlZ3KXaeX1FAFYDjOWtph3jG1t7tyl5qV9tJFFrq4
         H1SlkYlhSoZEAv+uHI5HV4+nuoilteYDpNr5pUOYzwU95BCTT0iHvsaYG0g8tEKu2o+h
         VdqZTZFgU5IZEgYgS4wnDkxY0KT0/bCbmZXnWPpWNXTf/UcnCB+wkQ7yuoYBmwshIfvM
         w36UhdH/Dgi/DZt+Ba1M2iMc3qdVpWAHzCkHWLXsJctuxI5cdX2igJsW1aatiAf2pQXh
         PqhImfJvPYUxF7FNcVrgmKTwI8tBQLEDQtlGNEoGznvqSKE+8p4pR8VgLtXqzu7Ed0XY
         OopA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796383890; x=1796988690;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sdHfAwVsSM3RcFXjJBfo1djxmQ4t9JJY0AduxKTzTBY=;
        b=kmgL/ac9YGdiEbQ4HS7pAzFn5lWa4sDmO8d9mBIzu7bYWa1cjE7Li3Xwyk5zopka0B
         WzgqpGTL1QBXTMGtNb7Fk2txjOzkQ6KqcaeGa96k+eC25vdZxlKyoys+tOJudM+UDXM3
         Oh2Ht7anW1Qr2L0mMUOP1y/BcIpXJ6kCqsvlZUI7+qjeUUKj2u7j4+t8396s25QI0tnY
         jqCtLQ+5LvfGbEi81UxBSNHDoFmDPDgM79Db1LBJyUz4p0cQ+aRJDyEq3bSgXaBQB0ux
         F265GQ6sZdQJEDabcdZS/NBYcOm1XlX2tNK1lh/MTxKDMwOWukh2p1CtVw3zmZy9MX+f
         jMnQ==
X-Forwarded-Encrypted: i=1; AL+hErFUQWC/Foe2sHUX9DEDDk2VBgOt41jdNy98knrGu+CLaVklqPDidY4v3xFwqg0HhWTPMCMk8IhDdDep@vger.kernel.org
X-Gm-Message-State: APuU4Z+rA6dljBiLVXryTdTDAkokSsL41U65W0OGqT7wc62aJ9H7Fi+C
	C6I4Ibn9IuP3BMyGGia9pBukyGP8yGcHiXo+E5e3ggHkr+8avT8fE3GE9EVLkfb47meRKS+RwVu
	1GFJkRefKPW3iTh6WNXJ/iqjsJPm0mSYflkVFiFTVHz/uBq2amY6R4AD018YdGf5z
X-Gm-Gg: AZFdTZdkUvmrewOaL1mNrVXUSmMOZlTeIHz9SAnb4JhwXYawpSfw/w3bL9XZJin17fV
	p0f5t95aO5ji1PgGxw6nQT8eOgdqtaaxLDyMroT+vcQHCc5WodXsU+k+gNwPab06r5EUu+Vx5Of
	8lgWMyTzGfA2OpJOfql0ugePR2Ck+Cw3/s4tkeNxAx+coRDarRMnzZNOiHdbcFkrK9sn2BFR1g5
	cmnUccnJg1o2wSq3HY20/68rA6gLnJ9VLOIl0SNh7agvODOAQIy5q5WPyEQPEORK/qVOfUKisg8
	3lDWLcJWZ55j40R1AarXR0BsjCH2+TKinc4b57bX9xmceFbVLP1rgqN4+xY7AM1n48JlZv0uAq/
	577nsMQ9cmKNkV8Q4CqxuUuD/Yce8NynAw67dGdhBoSOxUuBVCZm3Qu/LTZUIFYrr
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236281085a.7.1796383890114;
        Fri, 04 Dec 2026 03:31:30 -0800 (PST)
X-Received: by 2002:a05:620a:488f:b0:949:70f1:de35 with SMTP id af79cd13be357-94a82688638mr236275885a.7.1796383889588;
        Fri, 04 Dec 2026 03:31:29 -0800 (PST)
Received: from debian ([5.133.47.210])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1737db151sm4562774f8f.34.2026.12.04.03.31.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 03:31:28 -0800 (PST)
From: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
To: Mark Brown <broonie@kernel.org>
Cc: Liam Girdwood <lgirdwood@gmail.com>, Jaroslav Kysela <perex@perex.cz>,
        Takashi Iwai <tiwai@suse.com>,
        Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>,
        Pierre-Louis Bossart <pierre-louis.bossart@linux.dev>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        Randy Dunlap <rdunlap@infradead.org>,
        Shuah Khan <skhan@linuxfoundation.org>, linux-sound@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        alsa-devel@alsa-project.org, linux-doc@vger.kernel.org,
        linux-kernel@vger.kernel.org, Ravi Hothi <ravi.hothi@oss.qualcomm.com>,
        Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
Subject: [PATCH v5 05/24] ASoC: dt-bindings: qcom,wsa8840: allow one sound DAI cell
Date: Fri,  4 Dec 2026 11:30:41 +0000
Message-ID: <20261204113101.1141644-6-srinivas.kandagatla@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
References: <20261204113101.1141644-1-srinivas.kandagatla@oss.qualcomm.com>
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
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX8plROIv4ZyIf
 QJf2+ePfDL5AfyihCmk2KIFXdguP2tS9iSnSPxTBg8/XhVPUIfnPtEdllSd37CNKa+EO2OOV4Rr
 ptP2KoFsxNqK2vVO45ezJ9h31M/D+GLOTxwn08vWNlsqChE0bz8A9Xik0BCKs6Yx5hTdLxrhpMo
 i7OAvyk7xcltbc8Jb8BjPoGeRQZa9BBIf++ipMjUG+KZVR++PCjkcXSvgk7kkHmM30XlolNL+JU
 MuS2uDYpwnefGuciFxtpUjr+EgWtLZ0NOVlwh+ht6Z2HQqCo+8tFNnDSG8PSo+x+f2LAzTGIQnz
 HDwYc+D5jvCMcDtJqmXNTQor5Qx6iwqaWy8H/JhkxT5icPZsBxIpqnk4Aok8Gbt9Ch0lzJlOSGx
 G6zPmuf5ZBY9C3g1XuBzHK63zK1Wcgu8/aXMFlP8kKEUcOKjOjUdv5rMbLIA1ItEgJ1FS4PlsP2
 WVYHJTxZrZQ+Pqn3LGw==
X-Proofpoint-ORIG-GUID: DXgc3EJEedEJPf_nJQFNXOIEpJg4C0yB
X-Proofpoint-GUID: DXgc3EJEedEJPf_nJQFNXOIEpJg4C0yB
X-Authority-Analysis: v=2.4 cv=AOKPfg2Y c=1 sm=1 tr=0 ts=6b12a492 cx=c_pps
 a=50t2pK5VMbmlHzFWWp8p/g==:117 a=ZsC4DHZuhs/kKio7QBcDoQ==:17
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=kSI3p4Jxhxt2vPjtXf4A:9 a=IoWCM6iH3mJn3m4BftBB:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA0NCBTYWx0ZWRfX3kUF0DvGRYGV
 oANytS7t1RERwfYZxLL4I0RLaA0oQTYtlk0L2V2B8BXkSg2SRY0zkOyNytehfu9yXEQG41ZnBuk
 O1CdAmIgIMpBeBRlFoWwdNYkOXGuoxQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_02,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 malwarescore=0 phishscore=0 bulkscore=0
 suspectscore=0 priorityscore=1501 spamscore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612040044

From: Ravi Hothi <ravi.hothi@oss.qualcomm.com>

The codec now has a VI sense capture DAI next to the playback DAI, so
boards which wire up speaker protection need to address them separately.
Allow '#sound-dai-cells' to be 1 for those, keeping 0 valid for the
boards which only use playback.

Signed-off-by: Ravi Hothi <ravi.hothi@oss.qualcomm.com>
Signed-off-by: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
index 866c5e780fb0..42ae6d60a874 100644
--- a/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
+++ b/Documentation/devicetree/bindings/sound/qcom,wsa8840.yaml
@@ -41,7 +41,10 @@ properties:
     maxItems: 6
 
   '#sound-dai-cells':
-    const: 0
+    enum: [0, 1]
+    description:
+      Must be 1 on boards which use the VI sense capture DAI, so that the
+      playback and capture DAIs can be addressed separately.
 
   vdd-1p8-supply: true
   vdd-io-supply: true
-- 
2.53.0

