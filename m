Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797835544;
	b=uK+0FI4O6Th8NWnq0OQ1V2ZafuG52piUfoAC24wlZTvcmHQVkLGtjPnM3fgfSebNUTjC
	 lM3MOGEybXjKzA9Vasp5se14Zmh89cVeXnbDmou0Z4N4f3D6W9dtWS7wNwxj6BQ08Qwmi
	 Up1dkZbhWGLAV4gQli/XQt6pncJVrsRKF/+ny7Tp2scWEpEwkxLhsFcj3HEVuGrYdIUGw
	 WWNJxNM/hZAP4g3Q1v/Dr/p5rnTHllDBYBpEfRKE+rN0Bwk0TUjHnF7dp5zxuQrIo5H5z
	 306HNjr3naW10OnXRz1u8aUCi1H3qHZLzT5gnIT57zgH8ZPe3EyXqdEHYZyKBgve6lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797835544;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Info:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
	b=s2vFFKygw9twmPX6eihmNETuvvJQhe5gcvx/1bmWgYapa7FTDJUskFyEShC3Vtf6nj/G
	 liYhcxNTBsK9efKoZmUFftnDCyJ8Nyfod+my88xEpuJWPKBLlZoldDxn+axbHa98F2rI0
	 Qw1XVHUVrzONyPM74w/RUNOU5Wjz5P1a5RPvdyg7UGTjNSg/GgjBV5XhpwPIrQllTYr1r
	 YM2Xu5BVK0OG6tgsgaUZd+w4QVBr88kFR2AVD+E96YBJHVd7A+jl6O+DDbPz/ZVz7IYkA
	 Sz/3o8/K0i1TlwaR/MzUKsyE7q0nmmX5DU/+/VrR64z43vpza43piIJhyd1zUqgiCjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95D40606A335
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95D40606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=WJcwpvnW;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=R0pRXxcV
Received: from pps.filterd (m0279864.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL4afqq3602946
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=NU7FwGqzNOuJBCz05dj2Az
	VsSV7cGQBusW2vdF0svwU=; b=WJcwpvnW67e25F5yjeAPn6L/7wpGwz7uK+atHF
	XVMXQXf0ZsOBBLA4FGZO44Ed/bocT2OWDTUOENZfp1djv1kwCwpeUs8NwV1AstEA
	4MervK/IrjdFt+AAtqAJbqMiC8eAFtDqLMDuwLvQZ4NFfXrOqlUgXuHLZ9KJ2i98
	2EnesFol9JcEG8E4RGT16ByLUYgUPJ0tIYUzb0qQ5zbd8YTbMgs+BZUZShIgqBVO
	w8tZSfj9FKXgkO3moAMIogiDxb9T/0ycJGpRxcel1Bd3JDxdNCaLn2vo9oxjq9SA
	m0+WXvzy5p+SUiMn1CfbDe+jYn3ReqzTO7Nin8Mlw7BDKw8g==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk3k4uwa-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 06:45:42 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-38abcd4209eso1475458eec.0
        for <devicetree@vger.kernel.org>; Sun, 20 Dec 2026 22:45:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797835542; x=1798440342; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=R0pRXxcVZZ5y6RE2kKsWi4UdifD2NcHV5/b/AEDq/V0xVLbs54EZJdeqOMhtOfCLUr
         5OXtABoKftFZSUxOiryGlysZs8FZCr3xibalfj6tpq03wJF7BuvAwIQprrARiNT723z7
         2BlnP7LGJLGYTHpGRULLSJ6UNcJF1Ma50bnHGvAYarKEnQvTSQXiToUmnJxMGR0FPwX+
         eDCDeYB0rWGEJTD/KVONATsvohVY+GNefEhm+KdsjrChl5CzXmmJ2U0QNdQAYwg541+6
         fmtdCr/o8tiJQjyRwYIn9usZA5dyoKcBawFXX68I4gT5/HAfVy+Ay6XvMk4u6Gx+Hn5C
         iaLA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797835542; x=1798440342;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=NU7FwGqzNOuJBCz05dj2AzVsSV7cGQBusW2vdF0svwU=;
        b=xTKCJ5mN3LJFk0gZQaoDksS2CUcO+rB5bANzUf8ux6Pq+sj7YZMPVl+G3P1rX9cLwP
         aE4HXEdpTBcAnydd5irzhYspYitWwCiuav804Pa7qIyB3kZRLZBFjDQBMPyUrcrfYe2x
         Urt38WHatQBh0fYxOAntOgkpTNRvt7NFmc0uz4/AHgpQ33i7snJJ5BCTqcgG4aZRq3tl
         Ul5MaaqG0L9sthK3fipHlc/fH36HETUOK2rdNgcSXBrMJkOBE1xWkanQMSDnqcaQIq+E
         nU8XLPMakba5Xmha1dNglHhRXKlmS51G7aDF2vd1hqYD0EJoDVhmxJMJAkgt6dR/1A7+
         fTkQ==
X-Forwarded-Encrypted: i=1; AL+hErEU5Es9JBaAtmhKNDfvHbYAyB8HFe0vboKyyHEMnt0wq5BqWyXzC47CPHmCte+CAQlbTsytWwoyKy7o@vger.kernel.org
X-Gm-Message-State: AB4q+uGx7Vcrdrxg7L2n4oIBhMV68w650fg6DounYOd14WF2tc8db4ul
	UsAJjVpuTz+oha9GAkzXXVqc5Kmt6JoqMEiPjG5TVXqdeRCQALrEH1Ocwp1p0bIEkmCcfHPzT1j
	pqfBFM3o30hFUi3YfLlWQtnfn4aUXXMDBABVFOc8EkLt7EYVYQzznQp5iSb6yF7hS
X-Gm-Gg: AZFdTZeDkrZCnE4n6m/E2JJ7NJl90yXFuQvFMO3+YWIW2iULokDVFnLUOomlaEPOXmy
	gla5YINDTTjudYhdfDx03utCAVvE5CJ44mV+p9mfbuUhf/uLJLHD0d24ykzyH5OIR9MYw3/sgwi
	qYdquz4N2NAHnMbaRCqyLG2SyWUfIRqRBKrdH0KRCiKxC+98wHdqfcVrUikzDpKB2V7xTis+Yf3
	MjzgkJ2z3BwsDoPJN3/XMUCMPFap5a6xawdgDWdAnHmyILAZN8kG283dl7pAO+NzXfV/RKswAk6
	Btm8FN2TIRm+q5eANKPqwkPwxwrz74KTv9LfUtwq9vpU+e4mbjUP2JVLTZhFimIxqJdQEWhsXdM
	/59jWksnOhiOGkzmpFV0Rzba/Zr7tg9AXptKqWaNPdDpaO0kZY1r95oGUuwdNaQkGxXaA+9woN1
	hjaF37fjbS6UWcZIkXgrn9KkSLXrhARSUeDfE439nMIgB1ILZu499ZjMsVejdWMvXkQFUitEcUy
	ds3VGcwx3G46kdbkQ==
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776769eec.12.1797835542119;
        Sun, 20 Dec 2026 22:45:42 -0800 (PST)
X-Received: by 2002:a05:7300:4311:b0:38a:ae80:a496 with SMTP id 5a478bee46e88-38aae80a643mr4776746eec.12.1797835541652;
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a3376d4sm22860092eec.13.2026.12.20.22.45.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:45:41 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v4 0/3] Enable icc-clk support for Qualcomm ipq5210
Date: Mon, 21 Dec 2026 12:15:28 +0530
Message-Id: <20261221-icc-v4-0-51f95f1f668a@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAjLKGsC/3WQQY7CMAxFr1JlPUFxmmRaVtwDsWhSd7A0tDQpE
 Qhxd9wWwWZmE+lH/z3ZvouEkTCJbXEXETMlGnoO5qsQ4dj0Pyip5Sy00g4UlJJCkMZC3fnKOVe
 1gpvniB1dF8v+wPlIaRribZFmmH8XXlkwC0/n0WpQMoNU0lv1rdrOo3FqN6S0GS/NbxhOpw0/Y
 tZl/Va8R8iaUaid11CjtgH+QcsPys0VLRk1GEzVNc7a2v+BPtatIo4XPsm0riZ8k1DOJZq2RY/
 XSb7EFROPJ4wNuZVMAQAA
X-Change-ID: 20261013-icc-4519fb86668d
To: Georgi Djakov <djakov@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX7d5pEsiyBCWU
 XKPhzIu0qvpew2Dce90HArbs7MS7dJOgIB/IvVUDRlDxcyy4GJMesMTgeoj91B6hQ99YgVSU7vk
 849tYOi3jygXxhjLhkAqsSaXndroXgU=
X-Authority-Analysis: v=2.4 cv=c7Q+0h9l c=1 sm=1 tr=0 ts=6b28cb16 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=DJpcGTmdVt4CTyJn9g5Z:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=wl81dVeC2YmWyYG1D1AA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-ORIG-GUID: saQs9taUJDlnBfiSEKjs4KmloM_v7pnC
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAxOCBTYWx0ZWRfX8TfRP7ok8f6S
 X5BRUBRidn02ve7S+fwx3W/6G8tdvyfnF/YmFXJNgLL7hkk40DAMbXIxXz/tD5xjGyqnqVGoULH
 Iq8XDAXHb8DE8hmtpQSdrBNnO12SqBYxn6tmWOXgdHDTbgvh/9a/wtCa31FGf2DAtUjaCBiQnr8
 Sw6fYE+L7GOCmmv/SXtX+SJepKuDuYZtr94t5+re8Ta4pCDIpVXd9HpIMDFPXznuNP9+8FEexWg
 y7JM1Lddu5QrkYEqaeSUzL4yjj5rmjY5HUJYB8O7LVOhPi+SJ4ZiRR+xfuMGrEnF1jB9YaaPZBM
 6mvI9PHWRy0dV35TnZERfc8dAs90YSN6nSX57gmVP9disJen9EULN3u6dDdYAUqh1FfDWz+5EUs
 hFPjaCEc2cE2p4IzlUoz8G6tNbiZ0AeFEKErzsMLk1RZCxtEGD9/JrSXZyJEoWgpNjRWh77pdD7
 jegrkT0i12nN8hEivRg==
X-Proofpoint-GUID: saQs9taUJDlnBfiSEKjs4KmloM_v7pnC
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 clxscore=1015 suspectscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210018

Add relevant master/slave ids and update the gcc-ipq5210 driver to enable
icc-clk support.

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v4:
- No code changes
- Missed pick tags in the previous version, added them
- Link to v3: https://lore.kernel.org/r/20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com

Changes in v3:
- No code changes
- Rebased to top of tree to resolve conflict with 04ec4c08f276b (dt-bindings: clock: qcom: Add NSS clock controller for IPQ5210 SoC)
- Link to v2: https://lore.kernel.org/r/20261013-icc-v2-0-196b219e25c1@oss.qualcomm.com

Changes in v2:
- No code changes
- Rebased to top of tree
- Pick Reviewed-by & Acked-by
- Link to v1: https://lore.kernel.org/r/20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com

---
Varadarajan Narayanan (3):
      dt-bindings: interconnect: Add Qualcomm ipq5210 support
      clk: qcom: ipq5210: Use icc-clk for enabling NoC related clocks
      arm64: dts: qcom: ipq5210: Enable interconnect capability to clock controller

 arch/arm64/boot/dts/qcom/ipq5210.dtsi           |  1 +
 drivers/clk/qcom/gcc-ipq5210.c                  | 16 ++++++++++++++++
 include/dt-bindings/interconnect/qcom,ipq5210.h | 11 +++++++++++
 3 files changed, 28 insertions(+)
---
base-commit: a4dd24199129da616e98d6840b96b652bd7c2e9d
change-id: 20261013-icc-4519fb86668d

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

