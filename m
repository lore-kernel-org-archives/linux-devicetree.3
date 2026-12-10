Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796874895;
	b=umfT9MlV15/Vja34qypWbVxzvLGCrDnWm3/+UOo9rCW/wkbqHM1Eeny5sG2YPEHD/fKT
	 wbLXfnaBAp29b8yo04xB9jMJw1qriLATO33WRIkhTeg+Kvs9DE9QSevi3BRwoxg0P59/F
	 SMRVsqQShKdDRajP3UUFdIMxReJKYlMElvDvfkWuzkWj7cVjOmepV5AxHj1j5quJ/KRcH
	 O76g2vTiN8/AbCagSYCIxwXm8WH+g1MwA6NS56aW6S1lgzXVK4WaRQ5HveWkGjhg7nO4o
	 S2QuO/k1vNI8G//tOo8CaSuA/Jlk5LUKdaOasBGKjlyk9XFJNgkmd0pgekcNpJyVdBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796874895;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
	b=OytMIzKkc/XcWePpQ8IF4KaKGxHf1VW+w0TF0J+ckwjvdsJFE/i/Y8CHbbYqWjhyTH/5
	 tqzqCEg+JVC4/iLQXnxtTKPtappS+qn9WiVkz/1IJsdPVT37+DCjpJ4UZK2Ku7+LBYf4k
	 nzxLM5AGeDKa4Danuf8ugSoi2yErJieyLe4EuD30NEtLSDeGwdBLTDIVIueAKMhR1nt9l
	 1gI1zQlabNnsVgBRz76AEYtYNHAwdahNBzRxlHj6G6PVlxwX1B0G6nUKjrht3ikmSEdx1
	 +ut23pz9C1s1nDF+U0DtgswWSYP3tiASraxp7SoO50oXiCcqwI8l8nwuRjNNof6rJjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLCHEhSg;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B43D606A31D
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B43D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=kEdJLFNh;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=FLCHEhSg
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA3nZBG3562441
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=O1ljJ3HwKCpvclHomhYdV+
	VYGXs/EVCVpO++kINH7eU=; b=kEdJLFNhAcsJIprbv39jWOc8AfPip7nWrlVdQ0
	1eCGBe8+WbanvckiMzpNW9PQL/0aD4ByKIapNK5xdZ4i3G/MQwdBloURNdPaQBx+
	AQkhp0egUHoYat0giKR+Mf60ocXZ4cxxk+nVYv9XqQBAtNsV9U24WU+Jw2qko/wJ
	jYT35nCaKram4iiyMcRgaQ5xYcFlPXU8w49FnAg1kwN5kxgBcFhCjW0ODbj+cqj+
	pdtRwmBZI9z06uo3VAOs7ysHsMIX0n9I4pIf/NhXywn8tB/Y9puDzuci6vI0MQaq
	C7jV1pNKEJ0fG+v4tsVZtJPKMfeS5lNivgEkhpJOoyJzXHfw==
Received: from mail-dl1-f71.google.com (mail-dl1-f71.google.com [74.125.82.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfdbpsgb3-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 03:54:54 +0000 (GMT)
Received: by mail-dl1-f71.google.com with SMTP id a92af1059eb24-1b5d5f0dbd5so210898c88.1
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 19:54:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796874893; x=1797479693; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=FLCHEhSgrQsydk4IHsqiyuuAKdDwlLHFWzMxxjspSyZIX/6ugwOETNYrXN77TbUxTt
         BlyV+q4+eOwzMosEqwK4XvGSw7+wwkj1rOmp4kM9DXv0RkHfC7hImeodzEP7qXphSL2F
         skjIugHWUFjuHZV9N+UOd+Md2JhV2U1/2kneI/q4rjIQsprGorcVaSEowDx7jNDI+EpD
         fktIespVOuGj0wjXw2yuxq/W/81T7zztv5zx4IAK7WpBU3iyFIreQrsKlQ1gFUH0fV8N
         o4+EFIPHrUvk9a3qLdVFXZNyIEb+cp1qn0Xl5Ni6J3syhbiUaXDuo35cj/cesllBg7Gl
         JVMQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796874893; x=1797479693;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=O1ljJ3HwKCpvclHomhYdV+VYGXs/EVCVpO++kINH7eU=;
        b=NfJhtgFwPL9gklyORJpckXLjXq6ZuabWtXFJTjrGSY9JIUNfUekHyszxHATki0emyd
         SLwlOQq/mAkGTLDIf55TkPYhGEGYRsPGirsn7BoDEEedNsiPffffiz0bcqJ3ZCugu431
         lVuamsmXKUSRQaEM1i2CiVjmWuiNxsTrkIdTZvdxRTpBknnAlLEfSbuwEB9ViMUY5zP8
         8H0OJ74XxjxM9tyfmQCm4/pl7i3ZnMnIokU8DDFz/mRoGPyo/2MUNvVeVrJn+aMKigWW
         oiPoe3pZZlxMGVtPUkTYO04XK2EbcojgRsrrVivuCBIy47pt2VdVS3F2OvgjqLcNCzRn
         Wofw==
X-Forwarded-Encrypted: i=1; AL+hErHE07k1Sj3AmMuSFWSVf3vgBHbBUnTN/kqtH37zBuGXtsj82VMkw+MZfcICu/S8VUzp1ee2qP+QCtgn@vger.kernel.org
X-Gm-Message-State: APuU4Z/xOIP+Vy2Sx8vn+5bDoxVNDkbtBtio9qhZknmx+uYSUbN8cPUg
	65TyrG/D+qmNI1cc7Q2fthpzgRQZokYVkzq13qtRMOWmZFVVXkc8mJhFIj76xPXz3iHt4kpMpKy
	8EHyZDvSZxS6/RjlvSsfgen9swIRmL0aV3iuMA2BpkcMkLkpVgqAma1SfHqjEfolv
X-Gm-Gg: AZFdTZd2hj50BK4kIRJJWkiau2wm8ip+iOanGhRk2XUJ+cfZI7xPw1wJvXF9FAQ+Dct
	YqjtgBUhYcx+bfzSwXwSZGQOYORoDkX7+302Cq5ZYIFwOTGHpYyJfBkbvUuwUwDDztMMH13HZZv
	Yg+fwxmddflE7LNNChSZ1xfjD3OjiigZoG6ci0+W5qCUi7+tqARLlaXrxLk52S1/FnX+s7j/CiO
	4891Jy72ucWGy4sLc7x4idAh3fc2yne0gk7IjXVlKYRT/g/+SJt/Mwr/IDqYZeWf7mepxm34XWV
	NqC6wX3DCaEt01F+qYl2m5BpHk83DuKbXSNMS6rKqUvHKNE428vi0uPWf4RZ7Ofwsl8hoSTY8KS
	UIpvUeAbIzhDklfYAtzJv595BqoMfDHUzndavIK5WJNGqPBqB01ZOzrZsSDlkUG9FLZN83FpoTB
	JY9vVqLMWYBSfWbLqnDNw0JluEI+3B1J5r
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600701c88.30.1796874893547;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
X-Received: by 2002:a05:701b:220c:b0:1b5:d170:5d51 with SMTP id a92af1059eb24-1b5fe867191mr3600682c88.30.1796874893042;
        Wed, 09 Dec 2026 19:54:53 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y.qualcomm.com (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5fe689c7esm16557461c88.10.2026.12.09.19.54.49
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 19:54:52 -0800 (PST)
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>
Cc: Konrad Dybcio <konradybcio@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Jie Gan <jie.gan@oss.qualcomm.com>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Shawn Guo <shengchao.guo@oss.qualcomm.com>
Subject: [PATCH v6 0/2] arm64: dts: qcom: nord: add CoreSight debug nodes
Date: Thu, 10 Dec 2026 11:54:37 +0800
Message-ID: <20261210035442.762233-1-shengchao.guo@oss.qualcomm.com>
X-Mailer: git-send-email 2.43.0
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfX4PNalXVXRzLd
 pHgoLWIWmO9fLC55OXcEPo0u53YTq0FjMH+wWZsMjtbt9Hm+EzIFwG+dgIfitbMnuTI9DgK4TH5
 GzJ1WGuVoaZ85sHizU1XSl1FsK+skCo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxNSBTYWx0ZWRfXy8BAwCjMyAQf
 AZmqBRE0U9DtVNSRGjrEHpL6NJJUrjYMiAFdp3h0WGkAUin5iMp1p/7tiHj2WU+uSq7nf8kSbiN
 ZrmpgjrJznO97ErCwUTqxIygjB/87IubRDZeTzLvXwb9UV4sQh3AWnX3o0L4g2M9ttn8pVYelWs
 5PxH8936i2lHmaVPKu40Kcg5pq8y1LDgHmiXZSEE89ryqDdpOmSHs98fLBNUam3qCBrKe78j9qp
 uAOHSp04PcE+IPziYldOUQk6NljpY1bD87Pr+7zjz+8aaCH+JpGiAgXlNnqdO2K1MVGwbxml+xX
 Gce0izpQRpFOYWADn4Pz8y69rlHnGKRxmF21PMfNmyYnxIfWRFiDp89gV8Vd5N/JMNY08UVblgp
 neacoB53qXNQ+Ns8M2xEF714olqzpNEBmdqvFmU3RemBAPEJf7EqbXiNXJbls+KKrhVj6y/fkkY
 aAgjK9WSS3eqfchdcbg==
X-Proofpoint-ORIG-GUID: EZ21jD5tEzMNPDTVHi2wYlg8YSTSuKyW
X-Authority-Analysis: v=2.4 cv=ZYKIpcVA c=1 sm=1 tr=0 ts=6b1a228e cx=c_pps
 a=JYo30EpNSr/tUYqK9jHPoA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=cccT1mtDIcf74ZW_qZAA:9 a=3ZKOabzyN94A:10
 a=QEXdDO2ut3YA:10 a=Fk4IpSoW4aLDllm1B1p-:22
X-Proofpoint-GUID: EZ21jD5tEzMNPDTVHi2wYlg8YSTSuKyW
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 adultscore=0 clxscore=1015 lowpriorityscore=0 phishscore=0
 impostorscore=0 bulkscore=0 suspectscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100015

This series adds the CoreSight trace topology for the Qualcomm Nord SoC.

Changes in v6:
- Drop stray blank lines at the end of the DDR0-3 TN in-ports nodes.
- Add nsp2_tpda, nsp2_funnel, nsp3_tpda and nsp3_funnel labels, so that
  board DTS files can disable the NSP2/3 trace path on boards where
  NSP2/3 are not available.
- Link to v5: https://lore.kernel.org/all/20261209084023.534529-1-shengchao.guo@oss.qualcomm.com/

Changes for v5:
- Rebase on next-20261207
- Drop RFC tag as dependencies are cleared
- Link to v4: https://lore.kernel.org/all/20261130141919.105669-1-shengchao.guo@oss.qualcomm.com/

Changes for v4:
- Rebase on next-20261127
- Add arm,primecell-periphid property for tnoc and use arm,primecell
  as fallback (new dependency adaptation)
- Drop cti_aoss device due to it has issue to powerup on secure device
- Link to v3: https://lore.kernel.org/all/20261111041956.3639092-1-shengchao.guo@oss.qualcomm.com/

Changes for v3:
- Rebase on next-20261110
- Drop RFC tag as dependencies are cleared
- Link to v2: https://lore.kernel.org/all/20261028075044.431228-1-shengchao.guo@oss.qualcomm.com/

Changes for v2:
- Tag the series with RFC due to dependencies
- Fixed the ddr2 TPDM labels: tpdm_ddr3_llcc_2/3 → tpdm_ddr2_llcc_2/3
- Renamed tpdm-nsp0-cdsp-llm-2 → tpdm-nsp0-cdsp-llm2 so it matches the nsp1–3 nodes
- Link to v1: https://lore.kernel.org/all/20260922100850.527109-1-shengchao.guo@oss.qualcomm.com/

Jie Gan (2):
  dt-bindings: arm: qcom,coresight-ctcu: add Nord
  arm64: dts: qcom: nord: add CoreSight debug nodes

 .../bindings/arm/qcom,coresight-ctcu.yaml     |    1 +
 arch/arm64/boot/dts/qcom/nord.dtsi            | 3077 +++++++++++++++++
 2 files changed, 3078 insertions(+)

-- 
2.43.0

