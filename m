Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797678847;
	b=Hdj/nIFPtT9AC2mTZNRBXBuo44HkrJRP0t16w5LwDujTaJ9cgAbGA0LCs2m7qgu5tUeb
	 nV5bcTTFANYCdnO87j68md/K4k9EMHJrMOl32V3nvPfmeBQ/i1qOXmexo39uo/jfsbMZz
	 QMnqXitXOu3IwZc1PxhyH3h9pw7LsqpSJlz9wxf4v6eoSfx4rkwP+Aim4J41L3hdDc9Ty
	 tLPyC3xQApPL6uwIJD+3FPy6eIUeNpjCjgTkXeOFYgo6/NgsLYyS75NxTcaLmMS2aLRzh
	 APONLgONDxL/meCXI8QtB4cJMkjuRwzjETfAZqHBdfCIaUIzv6I/Wq2obY63YtqpOkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797678847;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
	b=PjUlZMRCFQHBSQ4CfvFVHE8XqVygH8irz/w0Jtb3czX107wscf9RxXqNtTdlgc5Y9aQz
	 iQQGNosoDvM1hTdtQausW6SYYL/u635MDl5I0oub+9VUIYvu/vN3jZiA7liqoWIbx8VKY
	 wRmuWiPfE0hs4gVXWJtLdPLtZNm8UegwZhKuOuPOzgt5ergoHLQkHTq+mBI+iMWBv2DJd
	 V2pUYyi2nQo7d9izMwkZQYk4hNUhdbTxXfcG93pswFSmN1wUPfQeFxUqogB3ASvis7k7n
	 B+RER/MnVpIpt3HSJZcNhr0nCNEBIBK/TzO+r761B8RA6EE4V/pmu0QYXdvlGwqdRzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwVqs9Fj;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1bJHyZX;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C421606A332
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2C421606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=ZwVqs9Fj;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Y1bJHyZX
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ6u5bD954990
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=1JgXjblcDKd9CyJO9Oyhn1
	Gi8VgCG32+PsjPFGEDR94=; b=ZwVqs9FjEoJfQTzTQ3w42WEDfvMEH/h0UTLr3t
	6G6Pdji4/ooxdUJ8BSqG5gwlWXX2CE5ucOaQ0OOA7lRFeel4+fZ44CFFFJKd7Uh6
	3UakUlfbM3m3HASZZS1fzWg7AQD3yL9IgPiqATgzhSkBxfOuLfxaQKqYV0UZTbEd
	C+TikRP+Mvs9OkboJn+dvWBwOYjXpu+oui77yQFRcwDKbD6VoFdLSDnwXr0Gu0sz
	/6yA4/AcN2N8oHTxzK1ZWF65BOxajoRzRZoGUo5L4Cb9hD7VPhu5TO9WnQ8Uc5mX
	UygVrzftn6hkmWJh2TLlo44GYocoygqhm+AK6pxMp9M3fxRg==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnh8hrw9h-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 11:14:04 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-93f5844e383so531035685a.1
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 03:14:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797678844; x=1798283644; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
        b=Y1bJHyZX4yZ0IJfmY7EqzTjR0JmUz5sQufsPImtHlHUCoyZbc1JVWM72se64iic11P
         Br02tdIpnrOn29LafMHKBrH39f1wdG5qlKw8f5Ts4nTgcCfEid6Y45k9c22S4mdJTSL+
         yVMZlUbCv8T/2TBgyvQ8RQMkncINJpwm0BQcCakJ8W6C4TgSq2AZ0ii1LRwQECRynw3T
         VQUEya4Q5r5az/0ILAy5A/gcgjYggYUgUj4rGCEz+X6VOPV/H3DIfz1kZ7J0Rwe4iU7c
         Raoe8A1FI4pA5rqvkiDJ8WsbuGpxeE03X3wcPjhDTDwn4oKiY8X8p78y9ZmzwC5JZ6XM
         B54w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797678844; x=1798283644;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=1JgXjblcDKd9CyJO9Oyhn1Gi8VgCG32+PsjPFGEDR94=;
        b=HjD8kiqiUk0BGGx0T7MNQT+FrQGHFrPTA2VrDIB4jmlvhLxIm94q5KEcsMlTF42uwk
         f5PPdwC0j0FDmOcsNxT7YHjOFcrO2y4/+mLhFyEGBHL7TTgXJ9x6+5TmTiQWAB94Vdwh
         och57Zkl73ifyjI0gmO7Pad4J8xUnLCIV9tD4TlQMZxruB9Jug74HxwdHfnBfvjYbugo
         IombFNP7Pdcj86rO0tr1Zb1PRhA1j/4GUomPisyicZBpLWSTNI+zCRqPJqhfB6fjF5Rm
         0NciNQd5RQpcvLGj3tL2mmuLdtICB7YSXyEwwJdN7uzMOu7aoPyvu5UXBX5ggxnnGbQm
         rWCQ==
X-Forwarded-Encrypted: i=1; AL+hErFtcFrhhCd4XevERvS+fdsjUSH+Evb56Zfy/8vNvT1jwYYPgqM0tYizd+G3uIkJSrBEigewaOL3kRRJ@vger.kernel.org
X-Gm-Message-State: AB4q+uGcYjMk2PTUMLoX8Sn6WHTkvLYuAPYH+Ozgfk45y9lJPvFiLjZZ
	TVGR5ZMshsp2Fhzf6jYKzqX8JZqfTKz82sBZ7p5aMNLfTYcjmZ3hanCEXVTw1/Beyc9776lVfql
	uYvtqfHwBoVWHktFHTJ+rhA2Ty/4Zv/Sb3FmHUU+kKmdg5aJN+3fytEXLV54HyzOC
X-Gm-Gg: AZFdTZepoR0kPjcZasH47bOJs70iSjWwfl+FyyzExiEJC6uIyxx0uZEI+563kxEvl62
	DDo/InAehmhUU3XyWF5VPF8IG6SkiONFj6+zh0LkgyGq6ESi7wBcP0lKjnQsbGEcb8LiB9rvHC1
	gFjJIJ8ANXOIRN/hEO12K98ZDdgzTwh5q1SyTiAM0WgcZ/nrty8NV66KjQTFr5QXJ642TcMKgY6
	y29c3KKmzjX+OC80+30PjoZjhOrmkiEAi8v1ai2Gyn87NYo+xqXajbgfIRQiQFSBNsWuCDJqtQD
	k+9Q9JVD0LQZ3yIpqqGXFknARXwNTCHBvjDck4wDqMyPeO/JNBvEGswK+1k1jouVghTw5xYC0Uq
	DtrGrFJchMeRrpe77M9uHTpBE1gFoWzc4gQ9plcqic2cvfLTGvdAKcjBPC2ALO14I/lC1Zxgn45
	Iz0DoySOWvGKGlRLrrxiSJPmxOb9XzLwtwRgxUG5y6i1rrvZLkkq13A6aeInxv4Ce1UH1m4Rgp
X-Received: by 2002:a05:620a:410e:b0:94d:9818:fbeb with SMTP id af79cd13be357-951def4f76cmr251199285a.79.1797678844319;
        Sat, 19 Dec 2026 03:14:04 -0800 (PST)
X-Received: by 2002:a05:620a:410e:b0:94d:9818:fbeb with SMTP id af79cd13be357-951def4f76cmr251194385a.79.1797678843800;
        Sat, 19 Dec 2026 03:14:03 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be48b258d4sm4102631fa.4.2026.12.19.03.14.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 03:14:02 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Subject: [PATCH v2 0/9] arm64: qcom: msm8996: vote CX for the video codec
Date: Sat, 19 Dec 2026 13:13:55 +0200
Message-Id: <20261219-fix-8996-venus-v2-0-ad8a4f82ac14@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAPNmJmsC/3WNQQ6CMBBFr0K6dgitgpSV9zAsYJhKjVDtQKMh3
 N2CazeTvOT9N4tg8pZYVMkiPAXL1o0R1CER2DfjjcB2kYXKVCGVPIOxbyi1LiDQODMcUbeGdJu
 hyUUcPT1FYw9e6x/z3N4Jp62yGb3lyfnP/jHIzfsbDxIyMOWpQ11i0+X64pjT19w80A1DGo+o1
 3X9Av7Eff/FAAAA
X-Change-ID: 20261217-fix-8996-venus-3c9bfe9b0cf5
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
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3384;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=v/zvHb9nEDYeQM03Pns9S08lf29kCIgyVWq5dI1xk+M=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrJmb1aYL+mXLudvOwAA4Yad5TeYxlI3Bin1kEL
 E+YSirVABiJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayZm9QAKCRCLPIo+Aiko
 1e5fB/9TOKkTuokg/OvIGbuRBT1L9aMZ6OAmOUJa+/vq80KV8iK57KJyIqNyoX9Tag//lA1dBfT
 HGLWhKXABJ7b92PXW4paWo/LPjF6FH3AQBV5uYIc05TR1N3mls+LH9GEubOQkxTsffzv0uNdfLv
 yjjpyeYafPyIEIzGLj7QJPtHVfIvSTphTYxJkl8n+K1c29dV/ecsQX7/mxY7G3ko8lYmov++uxm
 c9tBvnDllK9ze5odvj/agIwwy4LXICKvsWBuJzzdlwztGi/1qrFkGTLIrv0LBZ26Rs3Lewfid6D
 1B7ZHqFFMUP0PTkz+F6QSXCAoejhrJhBcfDuYy0oxBUgUVZq
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-GUID: vLy71ZT1HyS0MRqnBT0cyK9c_p52GCTw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX7oZr8EHFFbHd
 3dqQdbKu1N+UZkOuikUcLOqXCUNtnrvHlIJUd5yMJWRfj+Ss1R8ECJU9ZpsUuUmR3ua+Y4hB5dT
 480ObKriTsQ1rSO8BUbBKg27H3GuB44=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDA0NCBTYWx0ZWRfX2XZc7rpiG4eA
 Y0e8cxhF0g1c1kAU3tpOqvM1po7mVPLr0rOqE3xuxwQvZLJ99nfWjZpS3kVM6M9Z7hkKJGTaSWP
 hDYdeRMRgetrCDSXi4BcZmh4TuQRfe2jJhQrPVlWJfyVjbHWRygkWe6MZfAVNwHYZh8997Bzc7M
 et/8AMKwWhQ/ss63s2Tx21lhu2TwbS6K7R+EKtSXrtQ84MtbZRsvqLv9NR5QlUuPBZpcd1qcgWU
 Lrb6v77KSG4N5jHPMAp/p5+JOdnAh86whjJfcefVB9Wrp5Ntope/44T4DigHpsSmslyKNON3njj
 QmvnX1v0L73Ln+55w/MI0UeicnRxOh81+ZyxcSHL3EL0ojAF+gRmQPfw965p/rgbjDFpEfKmOr/
 lNjUB8moKNYvFUFMIj0bnHZ83mZ2+p2Xx5pWiaq82MAjdTHMYIpEokGTu/C+Uqs5oicvFr9FMhu
 EoJJ26jQPshB1qEU32A==
X-Authority-Analysis: v=2.4 cv=c7w+0h9l c=1 sm=1 tr=0 ts=6b2666fd cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=57vAEU0CWGPhLNP-Xz8A:9 a=QEXdDO2ut3YA:10
 a=NFOGd7dJGGMPyQGDc5-O:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-ORIG-GUID: vLy71ZT1HyS0MRqnBT0cyK9c_p52GCTw
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_02,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 bulkscore=0 spamscore=0 suspectscore=0
 impostorscore=0 phishscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190044

Nothing on MSM8996 votes a CX voltage corner for the video codec, even
though its core clock goes up to 520 MHz for 4K decoding. The clock does
not actually get there either: the device tree runs MMPLL3 at the rate
of the early v2 silicon, so the top video rate comes out at 490 MHz.

Make the MMSS clock controller a consumer of CX, so that performance
states requested on its GDSCs reach the rail, give venus an OPP table
mapping its core clock rates to CX corners, and run MMPLL3 at the
1040 MHz that the MMCC frequency table and the OPP table both assume.
The MMCC driver also starts programming its PLLs itself instead of
relying on the device tree and the bootloader, so that the
assigned-clock-rates of the mmcc node can be dropped later.

There are no build or runtime dependencies between the patches, so each
can go through its own tree in any order. Without the OPP table in the
device tree the venus driver finds no table and keeps setting the core
clock rate directly, as it does now; without the driver changes the new
device tree properties are not used. The CX corner is only voted once the
venus and device tree changes are both in. The device tree change
needs the two dt-bindings patches to pass dtbs_check.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
Changes in v2:
- Clamped the 4K bandwidth values to the downstream venus-ddr maximum (Konrad)
- New patch: lower the subcore clocks before the core clock and its CX
  corner when scaling down
- Program the PLLs in the MMCC driver at probe, except the voted MMPLL0
  and MMPLL1 and any PLL already locked by the bootloader; the DT keeps
  assigning the rates until that lands (Konrad)
- Added a [DNM] patch dropping the assigned PLL rates, to show the
  driver configuration is sufficient on its own (tested on db820c)
- Dropped "clk: qcom: mmcc-msm8996: enable runtime PM": the vote reaches CX
  without it, verified on db820c (Sashiko)
- Dropped power-domain-names from the mmcc binding and DT (Sashiko)
- Rebased on next-20261218
- Link to v1: https://patch.msgid.link/20261217-fix-8996-venus-v1-0-f84dc98cad59@oss.qualcomm.com

---
Dmitry Baryshkov (9):
      media: dt-bindings: qcom,msm8996-venus: allow an OPP table
      media: venus: add a bandwidth table for MSM8996
      media: venus: lower the subcore clocks before the core clock
      media: venus: vote the CX corner from the venus OPP table
      dt-bindings: clock: qcom,mmcc: allow the CX power domain
      clk: qcom: mmcc-msm8996: configure the PLLs at probe
      arm64: dts: qcom: msm8996: add CX voting for the video codec
      arm64: dts: qcom: msm8996: run MMPLL3 at 1040 MHz
      [DNM] arm64: dts: qcom: msm8996: drop the assigned PLL rates

 .../devicetree/bindings/clock/qcom,mmcc.yaml       |  4 ++
 .../bindings/media/qcom,msm8996-venus.yaml         |  4 ++
 arch/arm64/boot/dts/qcom/msm8996.dtsi              | 38 +++++++---
 drivers/clk/qcom/mmcc-msm8996.c                    | 84 ++++++++++++++++++++++
 drivers/media/platform/qcom/venus/core.c           |  9 +++
 drivers/media/platform/qcom/venus/pm_helpers.c     | 33 ++++++---
 6 files changed, 151 insertions(+), 21 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
change-id: 20261217-fix-8996-venus-3c9bfe9b0cf5

Best regards,
--  
With best wishes
Dmitry

