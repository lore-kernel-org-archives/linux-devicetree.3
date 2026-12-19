Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797655113;
	b=gXsjsqP/0ISme0MC+615loIHTXYujKS3Daf1uNNrVCKhKeTJt5G1zWe1rxYZJiRSJ96K
	 CTnPHjM1c+Cu9uzvV4Gg58lL+J9RmIkn0lo4qaTA5dBqvMcr8PFyfY+/NbzkGn33fUW9e
	 KZONVwaglHkYsmZ/T4Mgkl701K4YPeL1AFUFHkMKYND8W2Mwb8Pg7muMLhkUoaFY2I0+Q
	 3C9Ia0/J22lmJMyWE/VykXJwGC/Q5aUTPw+Mu7Kr85CNSnfv7yj3mFBznce2x7G39jqSa
	 LXPWTzYVZ319oc44c/gaCckwS9JOn7yTXHCwhdeFYRZ2p0E8h2Oo4x3Q49OhRa/X08w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797655113;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
	b=oPWs9gkR1CJV2ogDBQL7QQoxFOBK2wnbOBCNfWSV1frlIR735PDjZKLRG3DjnZV05459
	 2u7jB2CDTIq6hmeQgXsCjGaZiLqtengXSFlWfIurFsnQON/kQMDpixPSWppgdUIT+YyXb
	 uUEQj37bYBpwxWPrz9Y9dGpYa1tSYuTvDxFM4yCyRbnURZK8HJv7ofxGW/Sst0nCi1tJG
	 yQVjPSMTvB6quUqBybFGLkLJ0TrvnVMx+McbBMduJ8ddYNj6QAaPVjE1/SRBcSDb4779Z
	 4vpWfqmGcfHJWymJ0g+m5hqvaaOlWXznePPd5u4qIOi/9BPZHe+C2mIpft43+aevTQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz24aWpA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="Eny/Vte6";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20E88606A32F
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20E88606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=jz24aWpA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Eny/Vte6
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BJ3Ygmx3654688
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:32 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=ZFti80iuI2cPhoo2HP2EAW
	JIWdJsuBRFCPTd7KlLTjA=; b=jz24aWpAjDWR/6ZxiAWU4OgKihVJRfwyo0RfYI
	iZ1ZfIhXGNU0UmZe5Te8fC4IerzctkLGxCl8ScocP/HUwQHk6Uspq9rB7Acq00NV
	N6y5DKGXN+26nm1mPuHTbNYbloerAP8WwcZEH3Lgl1hBWgWTJLf5mZIM6WLMLTdi
	rldIK0cvLTWagn/sJP0WX6GiFxB8wlGe8XMkJ1VNWMbzyz3P3Yt6TzXtDKBqr2VE
	ifV+tGPVMkTMitaNB6ECuD1BFeA+EfrB9LfUwda6+Etvj33a+oi/DtiehS2yM1PQ
	XnCOMNtk+NFj6wmBG8A8jmkTsvEb4E0VKbBfj6B3Wjkojc/w==
Received: from mail-dy1-f200.google.com (mail-dy1-f200.google.com [74.125.82.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnj5403gh-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 04:38:32 +0000 (GMT)
Received: by mail-dy1-f200.google.com with SMTP id 5a478bee46e88-389f9f0bdaaso7254806eec.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 20:38:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797655111; x=1798259911; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
        b=Eny/Vte6dCFe0UifnWwoVzmKxCb7xm3VsdwFeILg1Fa1wDgH2FhTYp7bRlUL4E5hWr
         8Uqjo/hqkmE6SWM/P/aXujRApquMV2C/N8gv0/ZZ/t95tdmuigNjmf/NasKYRW2oP2xD
         0AOziwZulQgyzkf8SHBD1fG4DMh4zgiQ2hu44Qpp+oomVwYRb3lK0Uo1VSyk75SoovER
         2jq0JoOtI0jw85p7w0wwBcyak8cWhpHnOQbctqKkYcsqxnMYDEb7U7ZpU4kQ0imLTIYh
         3cUlvjIYc4O4hUkXPb0JIMxnWyeWQXpxnKpiOzzV7cwr/zNpRh6i5CngHXnz/KjdDYR9
         xMag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797655111; x=1798259911;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ZFti80iuI2cPhoo2HP2EAWJIWdJsuBRFCPTd7KlLTjA=;
        b=r0vunGEeztd8BJLS0K/TCKeeTQ0Gf13e41J2io0rRuq5Fx3Nf2h1X00cvGPHmP5Tsl
         6Ot83//xuoDQW/Wym0S3L4maPH28FJ7wFFysuTby7Ax9ydkvzf0TqnADGE55KDjNqcdk
         RRhRIJGHmwBOYG5eeahTtMdD4Ua8jeiVCFRHLY0xhO5BfQC0qZkwSqj95hPFXpCzZ2gT
         bPtNTbt1W+7nIGMeHAPDreEhPBppVCivK83yM/j/b1ghTKiVGJ9xn961e02ztsNEaIFc
         FnBw8HrXOFqjpm7Dll6DQ+UTYaLUsz1lQv8KzVDVV9C951BIUK1o+4NgemJl+8gy8BIS
         JHrw==
X-Forwarded-Encrypted: i=1; AL+hErFud3/sDqYCY8llqg+kz/1jafOe5EUnC6KGT8va5ZnTkrqwS9f6tmjf1gHhLxHMXWHGHjNQpvGY3l3F@vger.kernel.org
X-Gm-Message-State: AB4q+uHwheNPHtQzOgJaJOmDh2iTsJ1fiUpBSruGtb7pfVHjo//T928O
	6jr6w3CVRb50kqI4ok+Soac6M9fk7UDtVfG6VSQ2OfomuDq1QoZDQOk+utJ7NzfYwOKFlrArVYR
	0zPIEiOhgyYSOW5BVhRY2jurhX3J6ZuI4b4TXf72nsIO2sncAvZZVcnGzIRPztTvi
X-Gm-Gg: AZFdTZfWrrHiyN7OmG/2mGjRFOj7Xi0q/YwthDiI/+6WXrKtHgN7bLfN0Bb+5QuTkwN
	DNQcI6SVzz2yrxXoplWdN9CTwUfKHvtCs2D02tPzFwo9qRvLtnfhfpnIc4g7jprD92Z80daLr6M
	a+zsSHWTa2FqrNHFutdck6D3FOo16L5r0qBzMnBZS1np7u8DAYF40iebx1If624SpG1F5xBwUG7
	ZvVSO9Xk4LqGesRp4Y+RxBm2QEJPhE2eADq+VwwQgy7vg8lmFlqs1r8elOHk3HKEax0hVwEy0Rl
	6CvdqoYZNt1WBPyuXD6BsSmm7NYEADpmjzmpATKo6N6sVKVXbDaQcFDv0ZB30Mp29Jr/BaRWhx6
	QKA7JFwLB9AZJy6N+bV8nNrCtnZiIhVMnykMWLoI/Xr7b0DH4QNDkVcPZuqtLzRif3Ll3+UsCeI
	aHPlUJiyKuZQtIABJFYBSErvctSjNI75ftrQ1j83wDCCTgR/5vQHJEFGJhT33pSAKuWoDLrsT5J
	U8SMD9AAy9AAEwD
X-Received: by 2002:a05:693c:a8e2:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38aa045c63cmr80555eec.22.1797655111330;
        Fri, 18 Dec 2026 20:38:31 -0800 (PST)
X-Received: by 2002:a05:693c:a8e2:20b0:38a:a045:c45f with SMTP id 5a478bee46e88-38aa045c63cmr80539eec.22.1797655110761;
        Fri, 18 Dec 2026 20:38:30 -0800 (PST)
Received: from hu-varada-blr.qualcomm.com (blr-bdr-fw-01_GlobalNAT_AllZones-Outside.qualcomm.com. [103.229.18.19])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a36687fsm2093311eec.20.2026.12.18.20.38.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 20:38:30 -0800 (PST)
From: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
Subject: [PATCH v10 00/12] Enable mutliple peripherals in IPQ5210
Date: Sat, 19 Dec 2026 10:08:10 +0530
Message-Id: <20261219-08-dts-v10-0-bb55f6058f9b@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIADIKJmsC/42S227bMAyGXyXw9RSQOisYhr3HsAsd6NbD4qyWa
 7Qo8u6j3dYxsBjYhQ+S/X0kf+itqTR0VJvT4a0ZaOpqd+l5gfDl0OTH2D+Q6ApvNBKkBQdWgBd
 lrIK8gpSky06mhn/+M1DbvSymHz/f1wM9PbNwfN9sUqwk8uV87sbToaeXUcxOlGhn/ky1xqXa6
 fD140MQXc5iUgKEpqx9G60xIX2/1Hp8eo6/Z9mRb9/uCsCiAW8k+iNqiUo7gWKKQyx8/Yr9sef
 na+xj/59CBJ596B/EhGxy3hgP0Sfu645gzuCxq+NleF3CnXAJ4SNG9xkjq0C0mbwk1Llg+Ue1m
 Ca5odGstGQ6gYVkPYE0dodWG1qqlZ6DBacpocJWeblD6y2tV5rfhDVkMSJH3cIObW502MzNMwj
 jNZmYDCS9R9uVXtL/pO2cWsh8Kry1uvgd2m1olCvNXQjnUlHF+uLNXm1/o/F28CfuQpSAGjAYA
 yrs0GFDb2oHprPShXTrfJvSHfp6vf4FMH3fGZgDAAA=
X-Change-ID: 20260706-08-dts-e830bb27c72b
To: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org,
        Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
X-Mailer: b4 0.14.3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX9fwnc2iTZdhk
 G+20TqINkrLx+dmyRr9ZEyhZcZRK6waZY+ZtH5rqMJJ6LRrePwQ4bDMf63b4nWZvLPFNqWGwo5Q
 idJVXZ33o4rQ2LEDcfhkbcDKW2icz7Ls3aFh5EbC+lTUzBN0Dt9ThoOdzqbsX/ZA4DPgz0RjxzR
 XGsxOI8WA7z0p0R1uSbL+z3HGVmfmKAEc82xzpS74Im0+RBbmzYBJ1z/+4Vky0WSPHxZuD+erzE
 l3GdNOjvOxX7fvmqKEeIlqEzg9AKXASVgl70o5+G7ZIDlbWmDHoQXOz1+zZbwwBcfnXJWPx+nX/
 8XBiSG9tu4cUxbfU7/J8x5wrsPcp3SxGg4pXEmji1yper4pS357wucVaiGkDEdUE/5ariTLyxgX
 kYvW28nbAcFTs18Nyjelkz2UDkJR9nTrR3RHXidoGSKNGaim8A4IARVD/awKn9DzwH0FxgKxJh7
 rkt3eAuLvxi0v6zi2ZA==
X-Proofpoint-ORIG-GUID: 12TxJthTtESqGbxqkDd_6PlW-9YcHtBT
X-Proofpoint-GUID: 12TxJthTtESqGbxqkDd_6PlW-9YcHtBT
X-Authority-Analysis: v=2.4 cv=SNXXx+vH c=1 sm=1 tr=0 ts=6b260a48 cx=c_pps
 a=PfFC4Oe2JQzmKTvty2cRDw==:117 a=Ou0eQOY4+eZoSc0qltEV5Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=U5yiV13DzWx6GhXiy7MA:9 a=QEXdDO2ut3YA:10
 a=6Ab_bkdmUrQuMsNx7PHu:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE5MDAxOCBTYWx0ZWRfX5OZIG7jI/BZw
 O3NPAHkj8Ef9Td/nGw/0xjqUG1c/l/aF2lT0FRwqnfjR3BzVy4JuZJ1wCiM17gRIwJM55M5YNsR
 Ub+/AmhgF8+jI+6zVhuKFJZoi0K1ZaM=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-19_01,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 spamscore=0 priorityscore=1501
 phishscore=0 lowpriorityscore=0 impostorscore=0 bulkscore=0 suspectscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612190018

This set of patches enable mutliple peripherals like USB, PCIe etc.
Additionally, it enables CPUfreq and thermal tripping points.

Please refer to [1] for initial review comments on the PCIe related DT
changes.

1 - https://lore.kernel.org/linux-arm-msm/20260514-pci-ipq5210-v1-0-a09436200b35@oss.qualcomm.com/

Signed-off-by: Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>
---
Changes in v10:
- Add dt-binding for rdp504 NAND variant
- Assign rate to "rchng" in the pcie nodes
- Fix order of vreg* nodes, and their properties
- Enable sdhc_ice node in SoC dtsi itself
- Move ICE opp table inside sdhc_ice node
- Move PWM enablement to board dtsi
- Move i2c pinctrl defines to SoC dtsi
- Link to v9: https://lore.kernel.org/r/20261112-08-dts-v9-0-c34de4f78fbb@oss.qualcomm.com

Changes in v9:
- Rebase to next-20261110 and include merged changes from [1]
- Add qcom,ice = <&sdhc_ice>; to mmc@7804000 node
- Add qcom,ipq5210-inline-crypto-engine change to dependencies to avoid
  dtb validation failure from sashiko
- Link to v8: https://lore.kernel.org/r/20261106-08-dts-v8-0-d91401955039@oss.qualcomm.com
  1 - https://lore.kernel.org/all/20260906-qcom_ipq5210_cmnpll-v4-0-aec5ed642f4f@oss.qualcomm.com/

Changes in v8:
- Fix pcie0 & pcie1 nodes' ranges property
- s/wps/WPS/
- s/cpu-sleep-c3/cpu-sleep-0/
- Moved ICE out from sdhci to a separate node
- Keep pwm@1941010 enabled
- Combine i2c pin defines into one node
- Add opp tables fro spi and i2c
- Pick R-b
- Link to v7: https://lore.kernel.org/r/20261012-08-dts-v7-0-77bd3d68d850@oss.qualcomm.com

Changes in v7:
- In 'Add nodes for multiple peripherals' patch (it has R-B Konrad)
	* Reduce critical temperature by about five degrees per recent
	  calibration updates
	* Fix placement of 'efuse@a4000' node
- Move 'spi-{rx,tx}-bus-width = 4' to rdp504-common.dtsi instead of
  rdp504-nand.dts
- Change 'reg' details in spi@1a80000 from 32 to 64 bit
- Add #address-cells = <1>; and #size-cells = <0>; to spi0 & spi1 nodes
- Fix incorrect placement of rng@4c3000 node
- Link to v6: https://lore.kernel.org/r/20261008-08-dts-v6-0-f9c4ec8664d8@oss.qualcomm.com

Changes in v6:
- Didn't touch the existing patch as it has R-b
- Add DT changes to enable more devices. Not sure if these can be squashed
  into a single patch. Please let me know, will squash if that is
  preferrable. Following were added
	Random number generator
	SPI node definitions
	I2C definitions
	PWM block
	Download mode support
	ICE support for sdhci
	C3 CPU idle state
	Support for WPS button
- New compatibles used are documented in
	https://lore.kernel.org/linux-arm-msm/20261008-rng-v1-1-785580a8b48f@oss.qualcomm.com/
	https://lore.kernel.org/linux-arm-msm/20261008-pwm-v1-1-0b8776398632@oss.qualcomm.com/
- Link to v5: https://lore.kernel.org/r/20260907-08-dts-v5-0-584e5ab50b40@oss.qualcomm.com

Changes in v5:
- Pick one R-b Konrad
- Do not remove ipq5210-rdp504.dtb from arch/arm64/boot/dts/qcom/Makefile
  and add it in a subsequent patch. Instead, move the ipq5210-rdp504.dts
  nodes to ipq5210-rdp504.dtb-common.dtsi and include common dtsi in rdp504
  dts file and introduce rdp504-nand dts in the 3rd patch
- No code changes
- Link to v4: https://lore.kernel.org/r/20260724-08-dts-v4-0-65e61a1061f0@oss.qualcomm.com

Changes in v4:
- Fix following sashiko comments
	- Add #include <dt-bindings/thermal/thermal.h> to dtsi file for
	  THERMAL_NO_LIMIT definition
	- Change tsens interrupt from edge to level
	- Remove ipq5210-rdp504.dtb from Makefile in the second patch to
	  avoid build break and add it back in the 3rd patch
- Dependency related sashiko comments ignored as they are addressed in the
  prerequisite patch information
- Link to v3: https://lore.kernel.org/r/20260723-08-dts-v3-0-074eb131f382@oss.qualcomm.com

Changes in v3:
- Address v2 comments
	- Introduce RDP504 common dtsi and two board specific dts files one
	  for NAND and one for eMMC
	- Move 'dr_mode' to board file instead of SoC file
	- Dropped 'polling-delay-passive = 0' and 'polling-delay = 0'
	- Use THERMAL_NO_LIMIT in 'cooling-device'
	- '\n' before status = okay
- Removed 'num-lanes' from pcie0 & pcie1 nodes
- Link to v2: https://lore.kernel.org/r/20260715-08-dts-v2-0-b060b68e0256@oss.qualcomm.com

Changes in v2:
- Change usb3@8a00000 -> usb@8a00000
- Ignore other comments as they are covered in the following prerequisite
  prerequisite-message-id: <20260514-icc-ipq5210-v1-0-b5070dfbe460@oss.qualcomm.com>
- Link to v1: https://lore.kernel.org/r/20260707-08-dts-v1-0-fce82e14cd1d@oss.qualcomm.com

---
Varadarajan Narayanan (12):
      arm64: dts: qcom: ipq5210: Add nodes for multiple peripherals
      arm64: dts: qcom: ipq5210: Introduce RDP504 common DT file
      dt-bindings: arm: qcom: Document IPQ5210 based NAND reference boards
      arm64: dts: qcom: ipq5210: Introduce RDP504 NAND variant DT file
      arm64: dts: qcom: ipq5210: Add support for WPS button
      arm64: dts: qcom: ipq5210: Add C3 CPU idle state
      arm64: dts: qcom: ipq5210: Add ICE support to SDHCI
      arm64: dts: qcom: ipq5210: Enable download mode support
      arm64: dts: qcom: ipq5210: Enable the PWM block
      arm64: dts: qcom: ipq5210: Add I2C nodes
      arm64: dts: qcom: ipq5210: Add SPI node definitions
      arm64: dts: qcom: ipq5210: Add random number generator node

 Documentation/devicetree/bindings/arm/qcom.yaml    |   1 +
 arch/arm64/boot/dts/qcom/Makefile                  |   2 +-
 .../arm64/boot/dts/qcom/ipq5210-rdp504-common.dtsi | 275 ++++++++
 arch/arm64/boot/dts/qcom/ipq5210-rdp504-nand.dts   |  17 +
 arch/arm64/boot/dts/qcom/ipq5210-rdp504.dts        |  86 +--
 arch/arm64/boot/dts/qcom/ipq5210.dtsi              | 776 ++++++++++++++++++++-
 6 files changed, 1068 insertions(+), 89 deletions(-)
---
base-commit: eba5c636b018888a010252f6bc791be6ccb02796
change-id: 20260706-08-dts-e830bb27c72b
prerequisite-message-id: <20261219-icc-v3-0-4ec48fa6559b@oss.qualcomm.com>
prerequisite-patch-id: 5d64106692a62c3308bc464f28e30d103c22b88a
prerequisite-patch-id: 1295ec5fc45e8d50ee0cc40744150fbe5a072a91
prerequisite-patch-id: c2fe1800fe769dccd37f94c19860a07f979e3c4c
prerequisite-message-id: <20260615085218.1421347-1-varadarajan.narayanan@oss.qualcomm.com>
prerequisite-patch-id: 66aa95814074faffb61393faa30396c42af41126
prerequisite-patch-id: 0a03dc1c91a2f0c03af823aa43f59a9005eb8607
prerequisite-message-id: <20261008-rng-v1-1-785580a8b48f@oss.qualcomm.com>
prerequisite-patch-id: 08aa18faecd4f3588cfd01f3330eadb1a76dcd13

Best regards,
-- 
Varadarajan Narayanan <varadarajan.narayanan@oss.qualcomm.com>

