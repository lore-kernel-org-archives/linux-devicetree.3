Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797407409;
	b=jXt0+KQX7XSOuLZG5WGEBWqUjZwRncpnFlNq94kwVLd8q7q1XU5p8jFTS/mLrlRYyIw5
	 m2p4erfSS2DqKWIS6IS58tNo2l6BEOYy7lTButj37N1tO6Z5OGOdLeLAFnvzX6I17hHyl
	 /gBvr0OXhTh8C+oWtODYwPeoBCXZbncs7T1pNAdtr5M1UJiDzgvIxdT5T8gO6LneerUCs
	 O7ul3XbrXncQgoCu3p3RibM/j7PgxQppBTAvMgHf/7j3RnLQHZk5/2uXGJrAdHUkTIy+O
	 OX9HeAiRJNdTLljL4ZIKx6i+Usy9RqtIp198n40uiLc8TYeCMXluQznvWgqS5nodLPw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407409;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-Id:In-Reply-To:References:MIME-Version:
	 Content-Type:X-Mailer:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
	b=TQMPEUvWEpHiAwZRzS91TjmuGbXDrO9N3u+a0fsnxdll/QSF0rN74Nl7loOLfYL34gv8
	 1g3Y19GemoOhS60IRqfZXeb8A3/6cw1ORJbdNyQJle/9f/Sro52wng41FRr0JG7AzQuPb
	 osI4hMzE+MyBU7mYgjohAgyL3AQ8cF57NZ/py3nxT0Iby+DsTA7PfMZagHVSEcJRxlMA7
	 b6LYpl0ey73uRQm5UZobpZc4zfHOjhylrbTa0QZ3OnhK7WkRKA1zvDfP1AErPxQl7wQge
	 K7tXWUFB9ZOW/ROrU8+2mK6rK/XmEOb/q/kdExvq/8uq7pfwPT1EdGzsZVOqKbohmzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="B/VHa14l";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8ED3606A321
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8ED3606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=B/VHa14l;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=ESGw1XZS
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG1awah2147269
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=; b=B/VHa14lNDZFyL/Z
	+o1R8WFn1jqp2phfZVTXGLtCTHk40rAerfl7raOtGZoV8p2iVyHIEUVELwQe+ZuL
	VeOSeTH2aA1MgrsAillI5/5P9aybvflYgYp6zFUUbU1puCfS/ok8/3NzA3yoHnOl
	zz7lTATyF8PNjDOcGE1TcSvQj2TXjDQIxUTUEP6wJIafGztP60bWM9HMCR+8Vwgf
	9zNlHdlBKX0iMXNhPRMpHZrDrx4I1MeR8lR6/UTsbC8EZqei8HfDH7Le+fRuMuOP
	XrOM/HR1AJHEmwC78SaOl6oC8XnOrhYdVdAEaUuZd/sl4NdWvdY5rw13RHzNyv9U
	euRiFQ==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkfx7smc2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 07:50:07 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3b539474efdso409290a91.3
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 23:50:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797407407; x=1798012207; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=ESGw1XZSooA7JxR1b3+FeSQu05WwlA8fjcJjASXCiij6bWB6A84RsPOEB3RvnrNmjh
         MMJBiEcIGIpW6rVU+UTicAt/chy8asTNEo9r7kR/83CWoirDLZLWr5zI7ZCVnSlswu4U
         dfl+dD3nuqVxxNUjjF9BQBHEBsp7K32JMC6J6djZYau6gKWoEs7S4nempdSg3lIPcC8d
         kjaVYH9zgcq2yOVjuxLwbuOFk45ThixMOLnGO3yqcYHWuz4vxJoKyqLp81n98c6CH4lJ
         TRkhlskCYh0/VvzT6WpUXSKTpC6BLGX2lL4l2zC68vYmobd9gLdOBDEMDPYz4LnjpylR
         Qvlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407407; x=1798012207;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=bFDknJ4fXT/F64E8PkcJMJ9wPvhJrQ/LHupuPtyq1E4=;
        b=KHnLcFey8on7z0L022XswlzAR3fNGSgGdIXrHI32MGog8jtbWVxIfIoYl7VcPqYDHF
         WJx4NfglycTt/PtC2YtQWhX2omZY+7sxdcA1KFRBZXBmHEclRQAZGbA5WLyoD/L3YZGT
         SeaV7fHINIgr7rjiVfcohUWt7OprXfbMHAfXclxVlm5bk4mJ6Qb04vqv9mPZ53E/AckS
         6iz3HPby99pyiWjfBxkJ9I0gXlK+/4IFcnYDLMY6WEbWt3VWk4i/2if83l5Jo3nCwtUj
         6TJA5/sCFlXTGcCi+IhLqQ1+3pNBm0dyG5+Yj/d1lTpcnzMCfZHOAk4SceCn5eObZj9M
         nj/Q==
X-Forwarded-Encrypted: i=1; AL+hErHF2dLQBCJzr+C3+F8zNmClDUxa8eyh5yYsM9eYybhc3mgfaVp/yC9NHaWwdlG53lQNcQ626jPGXQhy@vger.kernel.org
X-Gm-Message-State: AB4q+uF340EGR1YXzzduOwPwDvAfkevBLyWTyIM17alPWcy/O1DHVuVi
	0aEERijd+CMrdVhEx6WMZwLO2Bf3W9zxSHyxrwaXKXveoNFQzg1XzXqdiZ7PJ+VLhi6oFb+lDxx
	vPQPf4/xRsP+939jb/maIMGYZvKDaVM4bF5Raf+qm/VuLZYpE+lgSvMkwutjeZ9nP5ZdtLG7A
X-Gm-Gg: AZFdTZfrvkEr/amstpr5h+nt6SXIWb5oNBRNJkKcd7/o0YhBDRV/a4vn+Ivk4FQT068
	ZUT4MYPn+a5uNDzhuzxPaJbXSoach4jYVL6RRGpupAM9KHhyqZlf8TirVgvgihutocmlgyHGVnX
	zkJ1H0bSHRpktJAbdNIuSa4S6ulmRtdxU4p9DpKYlkZPVHxSVOZxjx1PQBCo11VRv1QhhH4HuZ1
	bjqYRt7aJTlpINE16dFkiJ9qNN5A4uZBqZHbE84EGqZN8H5Jaq04QWcYDkFsnGQqno337iVaHeB
	JVMoz/POZmrWsvV5FfKv4hZGAY0UEsBRAg4UdoIXvKOmOWcks/F0m6Kzq97Ic12wmJY6l/JakoT
	hZ2bagYW0wcQekkeuN3yRxtOWXfpKibX6Kk04Mo43/9451Q+RKbho0/6deTzRhqChltVwn9rH0j
	5QCkbiL6mUdbGK/J/iB9XoNvnBSEK3DKDSNA8hqDeQoMfmpvUTvjwCtOcC5axSNvc+vH0e/haJm
	Ur92g==
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773868a91.6.1797407406404;
        Tue, 15 Dec 2026 23:50:06 -0800 (PST)
X-Received: by 2002:a17:90b:278b:b0:3b8:a67f:d259 with SMTP id 98e67ed59e1d1-3b94631ccb4mr2773830a91.6.1797407405917;
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
Received: from hu-ninanaik-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm4368956b3a.38.2026.12.15.23.50.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 23:50:05 -0800 (PST)
From: Ninad Naik <ninad.naik@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: [PATCH 1/7] dt-bindings: arm: qcom-soc: Allow SA7xxx SoC compatibles
Date: Wed, 16 Dec 2026 13:19:48 +0530
Message-Id: <20261216-monaco-gearvm-dts-v1-1-39a5230075c0@oss.qualcomm.com>
In-Reply-To: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
References: <20261216-monaco-gearvm-dts-v1-0-39a5230075c0@oss.qualcomm.com>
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
X-Mailer: b4 0.15.2
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/QdOZd9LmBeu
 mIMMI3Dd1Xze7FDrF2XkO76a5Hu4fsKqTuZu0KJHLva16jJnINkms9u/qMYbTf623E/iB76fpXT
 BiQuK0721Qr+mCuYQSmHSkTutyhxsPsAof38/+yt/B0ss++Bh9pHbcgWKVtJEByhAJYZndpvsDO
 DWJ3gvWcFd7w2GW9dzAVUn0KRDMc/8wkUEKyaIcKLkPUv1BPiJr4pjqhOFoCVvVDZuBeAyOzgS2
 JTWm5aE4ghkiNtAq6Qanre8gJbfM/9gWuiqIq6Bp15kNeUTsEOMsFz5iaJM2xGclapT3Bwn8ssd
 otml2xd5TT4pnytAhkDNO4kWxvmVOCdeKJfc8Ph7aKVFZF4e+k1X2XtaFf4YEuDjBi7PrBBrwqa
 RldjVg8VerfN0bSu+S/Scjk0E2M65r+0MMCMMpqHRJMH0o900UirhubRBX42q/fkdasKlBJR/Np
 3OIvz7UeLOXdo6P8/Fw==
X-Authority-Analysis: v=2.4 cv=K6m3jCWI c=1 sm=1 tr=0 ts=6b2242af cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=EUspDBNiAAAA:8 a=OiKXe7W3Sk4siJuWcZIA:9 a=QEXdDO2ut3YA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDAzMCBTYWx0ZWRfX/wrDvL28H8bY
 Ezng8fsUZwSFmZtjMT6e8kchgquoT6A+pXQtEIVb2JcGRri46MRYpx8jJs/UqisO0EETHWWdM4V
 yEm3l0SEnKkq44jmUBLvc6f5vjGka3o=
X-Proofpoint-ORIG-GUID: Xf57w5gMRgFlC2Us9zHdF9sjBo9fsq2X
X-Proofpoint-GUID: Xf57w5gMRgFlC2Us9zHdF9sjBo9fsq2X
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 phishscore=0 spamscore=0 adultscore=0 lowpriorityscore=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160030

The preferred naming pattern for SA/SC SoC component compatibles with a
letter suffix only covers 8xxx parts. Add a pattern for SA7xxx parts,
such as SA7255P.

Signed-off-by: Ninad Naik <ninad.naik@oss.qualcomm.com>
---
 Documentation/devicetree/bindings/arm/qcom-soc.yaml | 1 +
 1 file changed, 1 insertion(+)

diff --git a/Documentation/devicetree/bindings/arm/qcom-soc.yaml b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
index 179aadc86a9f..797b040bb4ff 100644
--- a/Documentation/devicetree/bindings/arm/qcom-soc.yaml
+++ b/Documentation/devicetree/bindings/arm/qcom-soc.yaml
@@ -41,6 +41,7 @@ properties:
         # Preferred naming style for compatibles of SoC components:
         - pattern: "^qcom,(apq|ipq|mdm|msm|qcm|qcs|q[dr]u|sa|sc|sd[amx]|sm|x1[ep])[0-9]+(pro)?-.*$"
         - pattern: "^qcom,sar[0-9]+[a-z]?-.*$"
+        - pattern: "^qcom,sa7[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(sa|sc)8[0-9]+[a-z][a-z]?-.*$"
         - pattern: "^qcom,(eliza|kaanapali|kuno|glymur|hawi|mahua|maili|milos|nord|shikra)-.+$"
 

-- 
2.34.1

