Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797591098;
	b=T8hMBXrxupNpqt6aKFKT8PGokx177QKznMO2QjinGNl2g+d8g8PLw+l4FmcymgHHgUS2
	 8vu1JTpzrZma3r+Ha/H47JGqfsQsKzKqMIj4FiFdFizjSzfVOhYOeEmp2Gh4KslBsYBmK
	 K+g01hZ8VaTo8bp8zP9IqQOgqETAKKc/FYLU/6cG6u4qIFC5WS/S+BSaMGvxn6JSeUXpt
	 rx6tFCMb+sKlS7yEdKg9lUwW2RQepTVNAczJ4d12Z0viP5dnndDdn5YvLMKqCUcSc3AaV
	 vKSkEfOIAfzai81ubwndaI8o/qXS9hRHBoNTLSBo1qYMfnp7aLqjcLDtpOmyygQwINg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797591098;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
	b=atB7I0mevagQMtG78tw6zb0XsgnNVnxcIUykEwYy1WvzzF7+vRbSmuW+BGhkpUNcSz/i
	 ay+S3UlR0YM63NwwvPtzFySpbQosqwLC5ExX9X44jV3qpYq6YhIRL9bLrxuLEaivu8xvf
	 bo6T3li8G1AV9rn9kjMVrpmFMuRVqe0LifxVdsDbAe5ng/oIKnv9eKKXlOpASd4xRGouV
	 /iaJsmj0Q5+8WUn+H0YCvn71txNoCXE0/racdpEcADLyuDhUsJwCVnX4G8pp5fffXavn6
	 lNk/nHf5MJTX3QL3TqVwKZTWwQqnLFcW29qOhB47vcnEmqX448YE1qSzwyrn5i0lhlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="YDE/xYPV";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C52F4606A331
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C52F4606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=K9HQJWRj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=YDE/xYPV
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BI7QKT32017169
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=sh+j0yyBwGiHRvvuB+NnaW
	gThz3JWmTIAJCoSFkB+Yk=; b=K9HQJWRjIvT3wtaOOsH73AqwCbig6mPrh7sLVw
	7iGyiF8AUm+yHkVyQR8HkW80NdpdvNQSibvd2mZTpMh+limxk4Qo9cH5wvIzbvqU
	p71ZzPS/iIAnXVx2eypDEq23kRHRaO2FbfvIp7+AOSc8yXb12qhOBS11zNIESMxa
	e7piBLCExBjBOMl0RW+3NYjeZYsG51rf8TjfHpJ3lhn5ervCliOKtBAg340fKz99
	QZBsyjL1M+TqIWzqRRddbKrd1IiDVMPpYs9IhoHGcN429jy72f4HFLecrIHnX8Wz
	CdfEkArtDkHL9cukqfkBXHleWPsi+ot6w8te725iuPIB7DXA==
Received: from mail-pf1-f199.google.com (mail-pf1-f199.google.com [209.85.210.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmp7ab9r7-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 10:51:36 +0000 (GMT)
Received: by mail-pf1-f199.google.com with SMTP id d2e1a72fcca58-8e93df2e267so984058b3a.0
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 02:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797591096; x=1798195896; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=YDE/xYPV0PCHEWYbY3mHK/j1o5gJsyonw+dmr83vaIFyFBJPfBQd0YV6QEimaXLmiY
         c7PxxwvO2/7t2pMMBSAaBxo9zFPJ94rR7rvzhQ2pVcPz/AJTBTnDxtNgEL5WKxIfmKv2
         IVkwIm2oBhAg894twVxcnK8nbWwFppx6to3eotcoLjXyUlY2WajNhRC3OnvJbay3zVqs
         RzmIIq8kYZAxPYFv49jm0g+zSG3dp1wCG5R/7oUfgai+mN6K91phjb9hkQqJ9uREoLOB
         Dao/q2+cFVb8w4LztY4iXfJZ1lR1bocmFIzQf8/1qz6h+sfrOgNLKIGMhgjLZzGF5bmd
         QylQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797591096; x=1798195896;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sh+j0yyBwGiHRvvuB+NnaWgThz3JWmTIAJCoSFkB+Yk=;
        b=ljs6bq4IeGVsWcPsjpbAFdEqjrFHn+ki9Y1sgOUoLx0KvAuapGPdq/hkN+y2cFUZbk
         4TmjPvxk1CAXwH9x8z6a9jiZr+6AVZDsiUjQt0TmcypQKexk/t+0TKDdo3NGqUbCnPQ8
         VoMPHYt1t6XK4Qr3OTEwJhAqEq2gK2Jm5ya6ZQMR3jQxh0t0xvgpYv4/5q+C4x1fghbs
         iRyCJRVei0tXJdMPXGRB06tZ7YUkyqrzdtDNKxael30IXypwZ9emq47+GMtPG4Nviwn/
         VcKB2BZN1IOAy5flFy6JLywLq4MyLU43TrKBK7IZcU3HNtI5vKxvaHBIS0TvgkZVAKSm
         VlYQ==
X-Forwarded-Encrypted: i=1; AL+hErFtN6SKCYRzqXHq+ZR+FZL3h/7FyiJCmBKriAJwVw6YH70Uxav4DnQVP5M+VRIS+6mWx5brvwQQMcpf@vger.kernel.org
X-Gm-Message-State: AB4q+uGy/oz9X1xV5PntKg01F+5Okni0dhbrCPf8Sy1IcrtGX7HycJP/
	gsopwynbwwdTPCH5xXdiytMoX382DxGrvE5AOqv9d3bk3WusZ8U1J33BZrygSjsiWN15vysZuMe
	8u1JmNLKd+wkRvZRy58Xb6h71pg4sayOhXHZ+fWuciq1TvgJqtnX/nU9lkX56iLYk
X-Gm-Gg: AZFdTZdB49ZRYdg0W8mKZ/+rccZ2bx/EG0jM3OWG/7AEe+ejMqFHopdOTlLZu4iJ/8i
	2t08VFG35S1INYMj1y2SW6NIv4da19oE9FI11vjXjI/o1nlC79YUBxcs2X+SaCa4myXFPgSaVhu
	xYTqNciX8ZXiEJd3pHKYr4BnfgXDRGBbCwbVGgqMlHGuZym0Qsl5HkgRBUsa+GOdL4CUg531FBT
	jnfulngvPlr/LM0TeKOCFr1eekJPhqLR2SG4BS4rn1iiUlWnI2RMzRewHG7TyKielfm3DjCcZfz
	L8+8cvyqfec3kpJ6H3TO3QT3WNvxsIJ10Po8vCIim5N0JWwQhA7zjN0dUbHiiBz2tpi3flkeWkF
	GdhZe/tmDJyOdum2w0X7taMG1SfNOfnsWCgYwLGonKAo/kPGVBCshpNS3i3NfuMNKRJpiz4uD1D
	fbGPDGmoARp0sO2q8=
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048808b3a.39.1797591095695;
        Fri, 18 Dec 2026 02:51:35 -0800 (PST)
X-Received: by 2002:aa7:88c2:0:b0:8e1:9dec:a1cb with SMTP id d2e1a72fcca58-8f210636f08mr4048757b3a.39.1797591094684;
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
Received: from hu-jkona-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f234a35009sm1256293b3a.47.2026.12.18.02.51.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:51:34 -0800 (PST)
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
Subject: [PATCH 0/8] clk: qcom: camcc: Add MMNoC voting for camera titan
 top GDSC
Date: Fri, 18 Dec 2026 16:21:12 +0530
Message-Id: <20261218-camcc-titan-top-gdsc-mmnoc-voting-v1-0-b4865dc93199@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIACAQJWsC/x2NMQrDMAwAvxI0V1CrEEy/UjqoiuJqsBxsEwohf
 4/peMPdHdC0mjZ4TgdU3a1Z8QHhNoF82ZOiLYOB7jQHChGFswh26+zYy4ZpaYI5exHcSzdP+GH
 iyEOI9IDR2aqu9vs/Xu/zvACuWUOVcwAAAA==
X-Change-ID: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823
To: Bjorn Andersson <andersson@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: Ajit Pandey <ajit.pandey@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, linux-clk@vger.kernel.org,
        devicetree@vger.kernel.org,
        Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
X-Mailer: b4 0.14.2
X-Authority-Analysis: v=2.4 cv=feo4WEQF c=1 sm=1 tr=0 ts=6b251038 cx=c_pps
 a=WW5sKcV1LcKqjgzy2JUPuA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=EUspDBNiAAAA:8 a=FaHtnf7xKVdr_pBR8CwA:9 a=QEXdDO2ut3YA:10
 a=OpyuDcXvxspvyRM73sMx:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX1rvxyJXpofkx
 mhXl5eIr9r/mQ5S9TMWT6nIFLjMPpueD7ESefbOeb27gRRncCD+CKEw/15/60j+qZ7N1dxlQcRb
 oZiTdhre9XXeHfaML7tCBU4rirB44ZU=
X-Proofpoint-GUID: 5YuCjK0gQ6fEZaeQtgVzr6oeFBYCcOT4
X-Proofpoint-ORIG-GUID: 5YuCjK0gQ6fEZaeQtgVzr6oeFBYCcOT4
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE4MDA0MyBTYWx0ZWRfX3yKAwDiNpEIG
 jo+AXDeHb8FObM5LE6pHM9n7oZYTgpeQJU6Ytr5bDjBCJDlfVtem4c48AXfl88vVdQQEpkfpav5
 CvicuCIIG0X2xNM9kOvqu+13xxM1GC7l7SH708BUYe5AejsAEh15pu0Je17tmWhDrGrEiQRMZts
 JGm4875cZcdgQ2+Xrmy5hrwAp4szeHLaizUmLr5kJ4CAN5HOiPUV9mX+X2NfcUlypL/+sD3uVri
 387n3fD5fpfhEbrSftzaP7druB2VFQtcl1rDJq3jGTLUM4oDM/WT+XZvFo0j89SZyhfA4v4Eti3
 15SWq66oRgPsAvXpT6kBmUFvflO06kzJGspedaguc6dq1hxMobHcplwImBJPhMd8cGltjzQf0xE
 Ql5I+5jJu3Cu5v5d30FqvgbdfYM9sLiMcQS34+NJeGmGU3rCbHGPMhk/+VdBszsZKy9MYUMZW1p
 QNWgsRYq0I0t4mYxX+Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-18_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 spamscore=0 bulkscore=0 adultscore=0
 lowpriorityscore=0 impostorscore=0 priorityscore=1501 malwarescore=0
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612180043

If MMNoC collapses while the camera titan top GDSC is still enabled,
MMNoC can get stuck, causing subsequent bandwidth requests also to
fail. Fix this by explicitly voting for MMNoC bandwidth while the
camera titan top GDSC is enabled on Qualcomm Kaanapali, SM8550, SM8650 
and nord platforms.

Signed-off-by: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
---
Jagadeesh Kona (8):
      clk: qcom: camcc-kaanapali: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8550: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-sm8650: Add MMNoC voting for camera titan top GDSC
      clk: qcom: camcc-nord: Add MMNoC voting for camera titan top GDSC
      arm64: dts: qcom: kaanapali: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8550: Add MMNoC interconnects to camcc
      arm64: dts: qcom: sm8650: Add MMNoC interconnects to camcc
      arm64: dts: qcom: nord: Add MMNoC interconnects to camcc

 arch/arm64/boot/dts/qcom/kaanapali.dtsi     | 3 +++
 arch/arm64/boot/dts/qcom/nord-embedded.dtsi | 2 ++
 arch/arm64/boot/dts/qcom/sm8550.dtsi        | 2 ++
 arch/arm64/boot/dts/qcom/sm8650.dtsi        | 2 ++
 drivers/clk/qcom/camcc-kaanapali.c          | 6 ++++++
 drivers/clk/qcom/camcc-nord.c               | 6 ++++++
 drivers/clk/qcom/camcc-sm8550.c             | 6 ++++++
 drivers/clk/qcom/camcc-sm8650.c             | 6 ++++++
 8 files changed, 33 insertions(+)
---
base-commit: 4ec6bc80cce1534fe02ad10f031a47952b7affa7
change-id: 20261218-camcc-titan-top-gdsc-mmnoc-voting-ba2a8a202823

Best regards,
-- 
Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>

