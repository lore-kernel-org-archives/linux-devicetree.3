Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796155184;
	b=CahP5tYapgUZNi+472GSWFD1I0Abm1IPENGNVV2SNB7jRv9GTOBrfor6n+6ZHPkvAnTx
	 gPHrQASqklMyUM8Yy45nQcNc+cl4kiq8oRR2jnFJgrheucsZTx6gxxqaobTNbROKtSxwJ
	 Gn4kOtgWayOMVmOwAWXs+LeobZ47WyzStpDiiYDKXHajEpCAsFIycJKfCNVv8KhWPsDlX
	 fYHDOTEDPWS1z3IAmmGKzggZtTnoWvUrY8SOCUWzYyOg5tDlVctfNkf4Q7UQpr5wKcJL3
	 wxkPhtDxi/5+1qPuTUIvxe8Sk8LD9rdlMTZPULy11buVKHe0l3tkmJ/gFljJ6k0WvwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796155184;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=yDwfu89YnHCteSs2Osc6xG4v4t4RbAFsdfzcZEa5OU8=;
	b=u3a7C5OaAvzfb1jRbL7qRf61KDaM4/CYUkHa7T0M1Jk5TehlHvEjzOIXGn1Aa4dVHXp3
	 gIg15bShjnQOJufl16St4Wa83w264fJoFDN++BJ78nFeUl/LaSsk8mx3S6fwq2d7N20sp
	 D42drz+X/wnP7ACFvelS+8HSBB5Zg8o4aF2SsVMr01fVWK/kk+0O/wjQl5fb12HxeuTMl
	 VKduWm192PIed57Vt/5tx6UL5pLAr/rmq6k++iHu3NTPxj6kdfoPCY5WAIvlAPYLWKjbh
	 0jVMOQN9IuCThR1LIcVGKO9m4UOCECevBB+pyNdedzaMQqHtdmq5F4ijeBcAInSTFgA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MteXlLuH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f941B+Lj;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0D820606A320
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 19:59:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0D820606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MteXlLuH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f941B+Lj
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B1J0xSX2540250
	for <devicetree@vger.kernel.org>; Tue, 1 Dec 2026 19:59:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=yDwfu89YnHCteSs2Osc6xG
	4v4t4RbAFsdfzcZEa5OU8=; b=MteXlLuHGwRS0KMet/DDgOeEOnSSER1UrbK30M
	pc79e5jXC1Lm+eOPgS/UVugej63bt9yFUMxl7shVgpvPOq0FMy0Yh+KClzOEW8CN
	saS/oGkpV6JdE8y5iJPX9WK837uCuRGGwdIMMOUzuM2PHwJTCC85JhDWt9ohoW95
	Q9cdzBMUysThegRESl4V6QQUrHfn2UwQQHslN7I7ozzpIr7WZwtwjEtvbRArwnli
	UqgIkE9qWj2K3zVwinW97PBahkWtDlTtjTeWbgB16YSFcFi6H2C1AsNVecC0gPUO
	bjk5Eg3V/N1sM5OowB//JgPmmBNMZvns8soQJ0Z8GefkTUqQ==
Received: from mail-dy1-f197.google.com (mail-dy1-f197.google.com [74.125.82.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4ja29vgrry-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 19:59:42 +0000 (GMT)
Received: by mail-dy1-f197.google.com with SMTP id 5a478bee46e88-3869865a304so14326252eec.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 11:59:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796155181; x=1796759981; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=yDwfu89YnHCteSs2Osc6xG4v4t4RbAFsdfzcZEa5OU8=;
        b=f941B+LjE92OD+N3taNEHz6FYT6T/9yd6fFUyVVTwkQUCJzmi7EWMnnRpYh5UVSfqU
         5/IxLTBs2qa8D3VkhfSL+VgAhLb4J/Sph4CV6pN2t/j4fBhjF5QeUJh+B2rt75eO7oDU
         xZAZMFIm2s5y0Wj4N1K7qBylP0WcqwEJGYevwn5fUejQ3w0BoXFv4LUHgMa4layK7EU9
         DyHdUQfDb7dsXPR9exj/eCho4cuWJ1b89ardvVsZgFtKvBU56wp3om5PJUSFcE/8E+EJ
         txF1VH1FsYXPaZwT8E96Bzdh6sLW+H4L7rvXgKl804rHKZHyKFNh5o3lE+6Spl4Bu+Mp
         zlrQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796155181; x=1796759981;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=yDwfu89YnHCteSs2Osc6xG4v4t4RbAFsdfzcZEa5OU8=;
        b=hvVSBS2P5pNSoZAFr8B0KJai9RHkbfTXBmoA4B5nnmI6jBE2NNzN/cEgiWiQKqGwpK
         3TFn3tqcaKPNwB2qxt4IvhPCoNntzw31zJolvSCmYPmATOY9m+ERJxdDUu6sRfIj/DC9
         AHpTshQTy9RTreNtkEv/Dp9nDY2GAPfFRtcuQSnlzyq99ISxQYpe+uDxIh1QOdYkx/GF
         o0fzASy/FDH4/295YIkK+hMUVtoQBbSzMlXispTPJnvaaqTS6yl0I2nw2dMM2B/Q5H5o
         2GoIWXlXZk8t0jJoFfHnAjbUImnrW4fbcwCXtX/9QziFSCoWVB1EAZJrRmss7L6nYKsg
         iKsA==
X-Forwarded-Encrypted: i=1; AL+hErEJcJ6FF4apgo5PixR0K+nf+NeRXQ/fOqnm6I2n0NAyA8EBVUu0HtOkQS0LMVglQdrymAyPMK5ZX5rn@vger.kernel.org
X-Gm-Message-State: APuU4Z9yx+4FFtzdm1VebuxKXpuEp7dOGSitHnTc4PwFmKvXzOxLtcvI
	/VzGNsfTivzQDW4Xnuq810MbbUAbmC0Jld2BLSmUoS3e78YxBJHHmsAG0TLgE0e9v6DALWp20ry
	4c1P/5IggeD9AqAheS9c6XjNZ3rCgZeNEpucF3pzz1wuBMguUrEZig5cD4BZ59hSp
X-Gm-Gg: AZFdTZfiSd80nrD/hOscefZKmLb1zQRIy1cjxpkXdgYyfgOofvVEzZQQe4R8tOF/nT+
	THUNHAJ+qx9ws67wejVJoOHZxISQ/jYNBre4eZ59aN2WaJda38zIReAxdQGOZu5ybdhKfugPlmP
	i+iBbRGhbIKqMmwN1R2qjK/HLsSMbAMFdshEMB+wqKCIr3TwSbiCNBiOE4AUMzFA51rNQNYRX09
	vI/F3SJECGm7Bd6sDUUJg0/Xoh6FW4h7xX/qaZS+1+mQmm/owA3CWM53kMxMABNAbct6xhRFD2t
	GlnKViK+uUbJOUq7rVHIHKMQ1A68R6/B0InGydIvAliSstIt4fYImvejAkQt5dZfs78lD10Zd9i
	yS52t8pDC5Eo/SouKiXyIY/1a6Umo7O2O75TRfXzuAjjXelOiPFjYZLn2stC/1UtZmlprgX74QB
	vpe00=
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr57868378eec.38.1796155181324;
        Tue, 01 Dec 2026 11:59:41 -0800 (PST)
X-Received: by 2002:a05:7301:3f0a:b0:384:8f9:bbf6 with SMTP id 5a478bee46e88-3857180d3b2mr57868340eec.38.1796155180655;
        Tue, 01 Dec 2026 11:59:40 -0800 (PST)
Received: from hu-mohdayaa-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38707b612cbsm47473879eec.4.2026.12.01.11.59.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 11:59:40 -0800 (PST)
From: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
Subject: [PATCH v2 0/5] phy: qcom: sgmii-eth: add Nord USXGMII support
Date: Wed, 02 Dec 2026 01:29:10 +0530
Message-Id: <20261202-nord_ethernet_serdes-v2-0-95bb41a719c7@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAA4nD2sC/4WNUQ6CMBBEr0L225K2KFS/vIchhLRbaSItdpFoC
 Hd35QL+TPImmTcrEOaABJdihYxLoJAigz4UYIc+3lEExwxa6lqedSViyq7DecAcce547ZCEPZr
 aN+rkK1MBT6eMPrx37a1lHgLNKX/2l0X92j/CRQkpvOmtYnVjjL4movL56h82jWPJAe22bV/nE
 /i1vwAAAA==
X-Change-ID: 20260923-nord_ethernet_serdes-c486f715f383
To: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
Cc: linux-arm-msm@vger.kernel.org, linux-phy@lists.infradead.org,
        devicetree@vger.kernel.org,
        Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1796155176; l=2666;
 i=mohd.anwar@oss.qualcomm.com; s=20250907; h=from:subject:message-id;
 bh=7LlgsKAx7UoRAdjHs/20h3rMZjBOJoDqvgdEA1BWB/A=;
 b=fzZFIZP56FcOqpChoVK4lEFAmMkprqns+IibSxD1JFb0yXwPL5fjT7LF2AnFU1SYlj8qNriDh
 fKo+qYLd1GUBcWKseqOHo1E2riDhMYH4A0XGpHNtJDxIyOmnuDPa6Il
X-Developer-Key: i=mohd.anwar@oss.qualcomm.com; a=ed25519;
 pk=7JNY72mz7r6hQstsamPYlUbLhQ5+W64pY4LgfSh9DJU=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfXy2cKdF+JnRQ2
 64CCaP2S5VTR49xc2WcthIM6U3XyuExUK1bu6TsD3ao0mE43WK2MgN1/9YvnrpjotZBDKkbm+Il
 f6foEp+8h83T5lhYTW1MTHKnwjQvyhT7ZETD+X+eQIs5hK8QEtX1WKxgDAlymK1xwPewu8mwK7h
 0Kf1YwO18IhiNVmr7Jij/BcboFXi2Lslyun+4WaEGvckdGEJteKv57uWS01RSuAgH8GZn+O73O4
 JGhm36hCtiNzY8s5M+q1o2jGNDTHihqrSMH/YuDvtKo1CqsEdHGqhaXGIGgXJS9TzmkAIFJJXRL
 lw06zxQKLVWeTHxnVpkkjgLNVj99gtfYXaDGLAU1fMvSojr2QRdBYZEyUFMLeJK2TsMflVExmGG
 2OOpAAGZGvkepjsZea07JhdmhQM8OUZKChQ0i6Z1SqRi4N6FPwwZ3G8q+4zDyOK8jVebzqmIySp
 AQRfKUZxA66fR/vtsIw==
X-Proofpoint-ORIG-GUID: MkD0b-X60-kZoIB2vWToN1TCRV01ESKL
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAxMDA3OSBTYWx0ZWRfX5NcdfEmdiqkw
 Pq8BMnGLnyiekwKkO2I3ceunQzQkW2ALV3SSaU81M3CZdWMtdiK+ezodwr/mFiEubHWgXNdAx9z
 QkFxavjwO3U51ZUwYycmW5L+yGfaHks=
X-Proofpoint-GUID: MkD0b-X60-kZoIB2vWToN1TCRV01ESKL
X-Authority-Analysis: v=2.4 cv=JvFkP84C c=1 sm=1 tr=0 ts=6b0f272e cx=c_pps
 a=Uww141gWH0fZj/3QKPojxA==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=bC-a23v3AAAA:8 a=EUspDBNiAAAA:8 a=JHkl9XYySt3rgwjAjG4A:9 a=QEXdDO2ut3YA:10
 a=PxkB5W3o20Ba91AHUih5:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-01_04,2026-12-01_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 adultscore=0 priorityscore=1501 spamscore=0
 lowpriorityscore=0 malwarescore=0 phishscore=0 impostorscore=0 bulkscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2611040001 definitions=main-2612010079

This series adds support for the Ethernet SerDes found on the Qualcomm
Nord SoC.

Nord uses a QMP v7 SerDes block, which is an updated version of the
SGMII SerDes PHY IP already handled by phy-qcom-sgmii-eth. The driver
currently supports the 1.25 Gbaud and 3.125 Gbaud configurations used by
SGMII, 1000BASE-X and 2500BASE-X. Nord additionally requires the SerDes
to operate at 10.3125 Gbaud for its 10 Gigabit Ethernet interfaces.

The series can be broadly divided into three parts:

  1. Add the qcom,nord-dwmac-sgmii-phy compatible to the binding.
  2. Prepare the driver for PHY modes which require different SerDes
     programming and readiness checks. Existing SA8775P behaviour is
     unchanged.
  3. Add the QMP v7 register definitions, 10.3125 Gbaud programming
     sequence and readiness checks required for USXGMII and 10GBASE-R.

This series has been tested on:
  1. Nord Ride SX platform, which has a MV-Q6223 switch, running in
     fixed link USXGMII 10G mode. It has the QMP v7 SerDes block.
  2. IQ 9075 EVK, which has the QMP v5 IP, matched by the existing
     qcom,sa8775p-dwmac-sgmii-phy compatible.

Changes in v2:
- Group standalone compatibles into a sorted enum; explain why Nord
  cannot use the SA8775P fallback: Krzysztof.
- Rename default_interface to interface and fix alignment: Lorenzo.
- Rework the series to separate out v5 and v7 support. v5 only supports
  line rates of upto 2.5G. v7, with its different register offsets and
  programming sequences, has support for upto 10G: Mani, Sashiko.
- Link to v1: https://patch.msgid.link/20260923-nord_ethernet_serdes-v1-0-f8ac1c487882@oss.qualcomm.com

Signed-off-by: Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>
---
Mohd Ayaan Anwar (5):
      dt-bindings: phy: qcom,sa8775p-dwmac-sgmii-phy: add Nord compatible
      phy: qcom: sgmii-eth: rename QMP v5 initialization functions
      phy: qcom: sgmii-eth: select init functions through match data
      phy: qcom: sgmii-eth: parameterize readiness register offsets
      phy: qcom: sgmii-eth: add Nord USXGMII support

 .../bindings/phy/qcom,sa8775p-dwmac-sgmii-phy.yaml |   4 +-
 drivers/phy/qualcomm/phy-qcom-qmp-pcs-sgmii.h      |   5 +
 drivers/phy/qualcomm/phy-qcom-qmp-qserdes-com-v7.h |   2 +
 .../phy/qualcomm/phy-qcom-qmp-qserdes-txrx-v7.h    |   9 +
 drivers/phy/qualcomm/phy-qcom-sgmii-eth.c          | 288 ++++++++++++++++-----
 5 files changed, 249 insertions(+), 59 deletions(-)
---
base-commit: d138596e9f822033490b2e577ec2ea64f2aa246c
change-id: 20260923-nord_ethernet_serdes-c486f715f383

Best regards,
--  
Mohd Ayaan Anwar <mohd.anwar@oss.qualcomm.com>

