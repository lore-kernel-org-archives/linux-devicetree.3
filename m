Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589784;
	b=IFf/uv6mMrYPzt8+T9MU03IQs15UFq39aFn02y6wRCPi40nA3BkdxMj5sedkzn+3EKO5
	 mBUt/vrXNzgvIofu2sfzCqShxsYpWVJA2xX+xZPVOJUDruSYycGV7X59dxBcpuXysprNd
	 avKvChD1WO7aTFW87XQbwZJ1YDB3Yv/DG6rumoFIJsxH+7TA+m/O6+Dh0Jx26JkSDK5If
	 rp0ydHKGaMwp372XR6umFA1Ov1ZsCVT2MkONXNI6NG6CYQIfLWGc/LLr8g5uxYR6Snulg
	 78orALtEPhkqzr1wVA3zIb98JLtd+iXD2o/q3gTIOZTlOn92sCyk9f4iRJ2qu7MbGZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589784;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
	b=WbnRXR0lUoSFx+41mil4U7K8DO/BwCMcD4ko7EQxKwPtnJRz5YfJ/wuU8zIBOrX/4XN9
	 3QDJlkx9qW/OQD8+6bQiSaAyB8RBGfrNq1kp3UmBqIy449nDIRoY0832elEGa5/znux8A
	 i55Gpnug/kchRn/gFl95oy7lSuNdx0a9FgYs7bt++5WQwEU9ByHeLh/fTSc08alq8c7A2
	 EooUgj62tWbn1NPPV5tY9qZ3pth8fZfDpO2260qQenOdpzK3RswnIlxu5Lm0c2aXGF2Dn
	 kkFUxBzSCqmBbW/ZxAComSP4tF8HtTDfAmE9q1WckQemCPhPKIFuzUpdTIKcKhCjmog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Wrv93/fV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E22E606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8E22E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI5Hq325;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Wrv93/fV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QSwX2018270
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ceNNHscxmbRaITAO7iB+3b
	WGYPkXGp5qiQKck9Pq1s8=; b=nI5Hq325flcpMh1NJbl4rVb9pcrK/i6QirIArF
	ELKNeLejn21MNvx3rYr64CCJlxy8Fam9aNYCumjE8ljBtpFE/W72P/w5o/LSRV2C
	4ZW1wTqMJXLbUzJyNEsiUw8vlPGORDaq+GFk8HwlAOyDaeIvxEJwe8XsBRgOjZYP
	IEKg400REQunN83CR8yLh6NcCogUx7G5j778RTGZ5kDQXe/o+uNn+aI8ZjGvT1lT
	VLY27FglBhZTrJCyG/epB7UU3H+xDBtJoO48sb925qvzKm32vnXzzJ3z7S3Y6Kqh
	z4fFDsAP6lMzsby68cT3Qv5XKBEDJJrrWvSdPpxUuF2SZHYw==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab79b-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:29:42 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95041ca2e02so157876885a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:29:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797589782; x=1798194582; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=Wrv93/fVTZtpGOM8cwpT/eN33BMF+cJlY88fJXRmAXxqOaqY7KUTIPVwg7xwpKhlmo
         5DFlPPWvTlmj+5BaaHjepwZIZVDk++bCzjVHLFtqlk3Kh/8AdvxFyDAVxWNA1KlTHD/r
         kOxmO7nTBwPUae4ndhqjpaQOedMTtOeRMo5aqzh1tn8dlTyxmQeSSK81gs/bJ0eL5BHp
         pWhQiqE1EnE1XcGZE+2rjNA09r/verhK5VqQnHw5HzJuFeVgQ4iH5FUvRKk4HPpoTdfD
         OMNyzIsdgqn8Fjo7U5TCY8DnLMa9TwIBbB6P6iVExNOYH9luAcatJoGzi0SZfchmvQwy
         jT3Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589782; x=1798194582;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ceNNHscxmbRaITAO7iB+3bWGYPkXGp5qiQKck9Pq1s8=;
        b=bf0o1kUnnrUHGAcWuJX271RxsnfN8mKf56c0S2BVoMw7cA3zcxsIf4W2tZc5EMypPI
         9zZhMpPRzb3rg0PTl0DgSv8ioXaIk27rsxRS1IPWAYQHzAKjnoIwNX2WYporlrQPHu2o
         rNNZFnNaDASyfXjPyDw1e5SFbpFn2egysU85pRm0cYsG1dqdTRaPRm45PYgeAy9/HBxN
         IyA0c6GHKuk3lbAfEG0msuAA9yioJ9TYJAZFVFfjZuL2OcRMCj6qy1mnDl20s/q0+MUg
         1MZSXavRouDJ0cRAZX6WToAgJ4R6JmpKn3NXBm+7AFCCpBo5L7AWpu0861hkLErKCJn6
         rKMw==
X-Forwarded-Encrypted: i=1; AL+hErELJmNpve7ylg0lTa+ek/B+BVCsh+KT3kKRwf6hP7lYDV58bmPs5N2mItlIaw356VQ+wMq8YUr8mrbn@vger.kernel.org
X-Gm-Message-State: AB4q+uE6BWO+ljt29EWHwP5n79a78/6nddCHWVxg/LyD7JmKJ1aXT/Sq
	UlUjAAYmpCCtssvXKZQkFtZcCQxyouD+UCw5XaWgVyWdp0D+tzKDQH+x7qShOlxodUZSiMfNlhR
	Wm83anDkycmwDez0NOp8ZRjetapRcQVsxbhjJIz2ajkiKDCzVtIyWT0qdBqmqwtai
X-Gm-Gg: AZFdTZcZ7NHPo5YixkhRZO6C99pC5zFaHDg8zCjbFlP8n0XjW9i4viJlc66BTfnN5Aa
	rdWAlAVLcgwtWjFugGLp4bZqi8mAgOteqiLXEvUxCKUDouwPJTMbEkdbRgBR37V8dy2FuItfl/C
	uCVf26q4UTiHROWucp2RrYMd1k7FlRzks4zz8NYdM3lz3RVmSF+z+fWq6m8j0l0M+WZdVCL/PKj
	aZuV6mts6tFjA5NTtAv+sirrrm/a1+T3ihMr6sr1Q1NKOrJWl2QHKopcksxcQRkFjxvLRTUKVFJ
	BbPGmkQbdVrBOMnHpI0Gq/vU2FCcBIIOrrP7KY6/XuDsptittFOQpOp8Lsxh7Z+5pEfrnnPTemZ
	p4kjUo+eLmTZyAMBqm1VEOXUNz5767x4fD31WWzvTPZNLCnXLpljYiKgTE/+nik4BIpM05wI9bj
	MfJzJfNOutkNM9BnOOtDJV888uuDTG0OLuXFleLPhZQaqGJDEDvAEdESAmddBxyhJd4Tr6RNtRk
	w==
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759375485a.78.1797589781618;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
X-Received: by 2002:a05:620a:6489:b0:94c:b159:dd2b with SMTP id af79cd13be357-94f13e1cba4mr759371985a.78.1797589781133;
        Fri, 18 Dec 2026 02:29:41 -0800 (PST)
Received: from brgl-qcom.local (2a01cb1d00dc7e0089167b9b97a26c96.ipv6.abo.wanadoo.fr. [2a01:cb1d:dc:7e00:8916:7b9b:97a2:6c96])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda46d19f1sm20585215e9.2.2026.12.18.02.29.38
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:29:40 -0800 (PST)
From: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: [PATCH v2 0/3] clk: qcom: tcsrcc-seca: fix the naming convention
Date: Fri, 18 Dec 2026 11:29:34 +0100
Message-Id: <20261218-seca-tcsrcc-fix-name-v2-0-b2c23a755b4d@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4LJWsC/4WNwQ6CMBBEf4Xs2SXtCkg8+R+GQ7Mu0kSodLHRE
 P7dyg94meTNZGZWUIleFM7FClGSVx+mDHQogAc33QX9LTOQocaSrVGFHS6skRl7/8bJjYIswm1
 fiSGqIFefUXK2z167zIPXJcTP/pLsz/0zmCwadGRNI7Xtj6f2ElTL+eUeHMaxzALdtm1foErRn
 78AAAA=
X-Change-ID: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Tyler Baker <tyler.baker@oss.qualcomm.com>, Lee Jones <lee@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org, mfd@lists.linux.dev,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Pankaj Patil <pankaj.patil@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Developer-Signature: v=1; a=openpgp-sha256; l=1745;
 i=bartosz.golaszewski@oss.qualcomm.com; h=from:subject:message-id;
 bh=6/f/Fcs6W9mkwEkv0IVMkhRjfWZHdmKqhwqas62qNlY=;
 b=owEBbQKS/ZANAwAKAQWdLsv/NoTDAcsmYgBrJQsRgbCU732SkklkHDagGwfvobo/670MKFSrw
 bp30ZWn/cmJAjMEAAEKAB0WIQSR5RMt5bVGHXuiZfwFnS7L/zaEwwUCayULEQAKCRAFnS7L/zaE
 w6HoD/0akh4sZHoce6kGCLzBC1V3Q9EOT7k0d6N1+d/OHgefuPSiBKxhVwqO4HxpMxNg7Pz4PGo
 Q1/IaKFSNoYVeCjBf+MLOlPQ1jAGQwdYN9iC5BZO3/CfoH/I+bJbC3yDCEzK3Li2csg+aWYgfz+
 aFs8vosZdvOvaKltWcuL5k6Os9Gi/pkfmSLTdRPUwUSO+QJ7B3v4wfj1g7y9aGDApsDp0Zj+/vb
 lNK05Nqz0mxEe4oFHb3ugIpRVssxMdbAKwE8nP83w0pUMSDDTFcJTa729w75xVdL4p5bArwKcqF
 ApoQi4HtIJmLq5yk5IWzb5qO10t6B4GZaKGNtS3Gh6YwtAVfR/xtNohtWCynd5GlLAPu5qlnrxo
 4Xj82s/2UTlLqP0aOp9qYPkPV+qaPioxNzbQIT8SJJCbe7A+C3xCdOWXEHPGSJHpQCGJwyB3gX5
 QzGmYJFmWNsYmYpH8MsOIB4RV40lRgUQi4znAumkFRpR4vFB3n9ljrIWg7KrKzE6iJJiyC43IXy
 NOBolNopDSUV+RhQv13ndR8U2/6Cuh5ilpeJWf3j4xwhE7pQ37jBv8mxr4OmMzAe8+pK5BTiMwq
 xI2fhlU7yhU8KTLeCJiIzTtnR8N/yhwwzaFIBnkPaNynaiHFe4BH+A5Ibu7sD5+o6UDHDVjdvQj
 5TUuPswNSuQ3rKw==
X-Developer-Key: i=bartosz.golaszewski@oss.qualcomm.com; a=openpgp;
 fpr=169DEB6C0BC3C46013D2C79F11A72EA01471D772
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b250b16 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=w1aiNCXcH8E5iN5nEnsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX9sGrGYlbgjDl
 smUtwpWKsBCVwR9EE3DpubjR/+MIwuBeuNCoaEDHMc55oAgjbws8dq9ybi7WlKHHSWVX47wMZnM
 VyxLJvujnJa9KkmG4sURAktnsqJ4oE0=
X-Proofpoint-GUID: SuWbO7xXiwRUY2Kuyf7KLtBSNd9SGpqI
X-Proofpoint-ORIG-GUID: SuWbO7xXiwRUY2Kuyf7KLtBSNd9SGpqI
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MSBTYWx0ZWRfX5OChjQ97fk7t
 oUmO7tuUBb4T42G8coTJ55vt+yEDg0AwFpGhGDlWH3Y+e0RfFFEFOC7a/2AhL59+Hu42QfonIlI
 lUcB5qD3VTUo/g5d/12o8hCPLbeRLyR9InfyTPFvBoHfQkUUlfOKuSgSyz98mjvF+nkeAGyIk57
 wE2K9KIgac+XT8HDKAYYQaejWdQcWvQyhZUlttmLA1MfWgosCckmbk68i845o8u8wg1lAKXGDQf
 X1sL2hffgH8NEj2aPVVRBcU4XOwEXSGL6LHR2/VXAYxS5JybWYvSbTrqqnI+LIzMX6lmdtoK7eZ
 nQ1RAhm7/kPOfYKbquDcyROkZgJasfNFrQuTYCNb75CRA4UAN2Gmr6/SF5lFLDHGlm4pfFMnA/A
 AvsaDgh1ekqKKF8g3dN5ZUeNtOrTWWiNU7Z433SJM9WyrO6h28Gwa9YRfCGQCR9eJ/Ngwr81QV4
 qzDo7pDQrtmIWYZDEFA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180041

The GCC clock changes for Seca used the "qcom,seca-tcsr" compatible to
refer to the TCSR *clock controller*. However, on its cousin platform
Nord, we use "qcom,nord-tcsrcc" to that end while "qcom,nord-tcsr" refers
to the register block modelled as syscon and provided to the SCM driver.

Seca too has that syscon so in order to avoid confusion and inconsistent
naming, rename the TCSR clock controller on Seca to "qcom,seca-tcsrcc"
and add the syscon compatible: "qcom,seca-tcsr".

The offending changes were queued for v7.5 but aren't in any release yet
so there's time to fix it. Patches 1 and 2 *must* go into v7.5 while
patch 3 is v7.6 material.

Signed-off-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
---
Changes in v2:
- Fold the MFD patch adding the TCSR syscon compatible into the series
  as requested by Krzysztof
- Rework the commit messages and cover letter
- Link to v1: https://patch.msgid.link/20261215-seca-tcsrcc-fix-name-v1-0-a2106e51f378@oss.qualcomm.com

---
Bartosz Golaszewski (3):
      dt-bindings: clock: qcom: rename the Seca TCSR clock controller compatible
      clk: qcom: tcsrcc-seca: rename the compatible to qcom,seca-tcsrcc
      dt-bindings: mfd: qcom,tcsr: document the Seca TCSR

 .../bindings/clock/{qcom,seca-tcsr.yaml => qcom,seca-tcsrcc.yaml}   | 6 +++---
 Documentation/devicetree/bindings/mfd/qcom,tcsr.yaml                | 1 +
 drivers/clk/qcom/tcsrcc-seca.c                                      | 2 +-
 3 files changed, 5 insertions(+), 4 deletions(-)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261215-seca-tcsrcc-fix-name-ceec8f4e0224

Best regards,
-- 
Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>

