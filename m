Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797360719;
	b=L3GtthCOHa+UQQTeosteAkp0AJhpeTl+Kl4EUIt/lmSePDgQgxEquX+DHolcMppYQd2/
	 Lq8Ln2Abkcgi7TK8WAfgDLgpvIv4jcaA5uMWNFQuDtBTgCc7jAHpFPfl6r3apr2cH0YqZ
	 oP/6lZChk/0YCNL/i0b2K2cMj6ZmV49xgt95wIDuP5H3Fp9HbaA4j7Y2XlWkZcwKaM9sU
	 06J1IEsMwv0/aUndV6o6QuyJ5n/ng3GP2J450X7EkbBMyjImy+CZwJlCaFx5Nh4HuQ/Ud
	 DRFDeNMOffa8RmrjDqJFQW2Ot/sYug/f/hWRvYcnEmr0YIg442+zPoWC/ZjmApxnDog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797360719;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:Date:
	 Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
	b=xidzS/QyK9s3xr3GKr2TobaJNe+WKp1KYk9tRVEAKLOrg0zDnFrVtkS1VPBzwQPdHY+U
	 4mLdTwOMR7ZuxIY9nesLcYNp8bGrRA32kJZLt26lHPChQ7zKViHAz70KdL6Nqj3MveHdx
	 vbMd/FmfxyYJnrE5s95w0xjlVmdEGpuT5hDfKSZNytpyTw9HsxyG/Ivr0WZqz92edd/uF
	 wDbQJysx0lbAF2y30SMg+37DHu0N9WjpO4YbUa8KPJ/XsGS0pCPXbHgtYA4JwpxaC8uqb
	 E23KOnosgIiporAH+o4mfQDOS8SoDXC0HQtCo3cJs8QqH59FeX16r57FfmhOMS37HLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="X0c/UBiQ";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E73D606A326
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2E73D606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=X0c/UBiQ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=icKj64mz
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwBHb889063
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=; b=X0c/UBiQE8nnTlZw
	o95R3oQZgFPP5vjrKmfuCu619Pd99MxwHKV6YEYGmYoRB2Oc5Fnyra8l6Ivxo7cN
	29P9Mz2M5v2pCbohqj9ZD9pLTzTzPl2D1NbESZGk2GL1gPQep+NhUHxPhTCXvn4P
	miWT21LWfbeIFpf5NP0og0oyVXhTRXv0i20y1i5u7N1F6h3OL+m8vheaH+/6ZL6K
	vrrAWCOKz6/b55ofQOv7723XgpELoFMOMYpe5Ggb0pTzwQN0V+JSQIyPF2GwjY5u
	rkZpnmns/WKOOrgmLzUvDgWl1SbGmtAxiLuQ2YkHkcvUFBL12Kxsiq0aR7+u9xg1
	7iyQaw==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk8m48pxj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:51:58 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e66b88b31so16210661cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:51:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797360718; x=1797965518; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=icKj64mzgj2J7Lg77MvCQR6km8bQlEpKuhUq4eTqSXswC2L8JkJyuBrTn99+P2tOAd
         W47r+UuOZNRf5XyYbefMgRZOOk7wUccX/9pUsr0aYafh89Dj4TvC3TDi7erDsFhkPwcn
         1iFToBt5E3xrk0BLNI6Ifu/y0jhW6XqQLntb0dZpsF4ItBPB3LRQesnxl50fyu8QD8pk
         VBx17KSa3/mgNJkCK2cisviYu+l/VAzTAqnWu+r2S5IzIoZdYDj4OZIQnDlNprerYdSr
         d+qHyuzUutiWc4sR1mOU8/XtjXthsot+7lNGZuW2I2wrV5kzN14aNabUAkdMdpd+e/Xp
         MyIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797360718; x=1797965518;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HGRqNPYhFcGEkbeeaMTucekt+O2FmCnaA1mqntNJuCw=;
        b=IXQt/BJaPsyhrnwHUauKqLD5nCm7jRtdd1r8DBLsvPLBYoSRTMzYM6cJF1qQKWYgit
         cJeNYlwT/NkSlKRFqP9w5xg3uOqjcqrmoUmKSRyQBZUdhQLGfDCEtLZ3gcXDcNfNFL4h
         Y0zn0dENwr+JoVO55lhZrmwgr3GpQ1QzA0fUc9tVvP6IcjRMsH+ycM8pKo4crcULnxYs
         5igvkxDGDpaV+8VKS0CABaYR+g7BlVeDwIeTaL83jlCB3vgPlOM+9Pf9Rz1plrlPuMDw
         tBNsxeAzJf605K2AGId+zZUJEk9tOEB9UyO0YHPqn2tsEWvkP/4OKgzeDvIlxLqZZTgZ
         vzxw==
X-Forwarded-Encrypted: i=1; AL+hErEdXvNNvNauMl26TAv79WGwiNYzuiKRWKasA9DH/z3nRkfry3zJ+DPbiaOpi8vga3lVRMy23eHG5NsT@vger.kernel.org
X-Gm-Message-State: AB4q+uG5KefbM3tLABPdDCLvGE6cxNkzD0069rnoMH2jLcTAsNl1aD7f
	dtJMhZnlMjUOHiHPp/oPLJdInGLdBphGtUTy/ufogOO0EDhb9EtJg/IhAJpBOJC7abiTPQP+9ac
	iawgmRP1Wi0eRT56TuU0tASBU9YfTobQaFShHab40tbuTkOVlUVZwnk1bRHFaBjM9
X-Gm-Gg: AZFdTZdKAy8s94zMQ110H3la36V2lmp5bqXU3tYM1zQkJ4e/3jpnOME7Ua1UyRCViPK
	4tx4y6q6q5tMNZlo3zJwZ0IBtHs7RQPWX4dDoSbB/gNuC/AnUcFie6wDGAVAN6vdQPD4WGpdwXx
	5aZB20xwl0BFPbVDkDMmC5tDtizAJyJ0picOnjdGMKMyDaV9XxsvU/C3OVoUcQ2ydqUTTiAqR5b
	akSGx7ulNBzgnuoXC9QGc6eGEb3JMKoR8zumnGjMEMj0OvnVJVIxgGQd+cPbxG4SPG+deaqubfh
	GAipScjNNQOkRkOMicMsNVMio5HUy2UcZuF6cSsf1QooPybLHPcbRS+U206XJz2PfUzCLSLLeLn
	qMeP3lMZNaCQnYVL46wLsK2THDkynhauNsPCEWx7H9VEFNm1sQ6bkkfofFIg9hNJQtM3BcAD0vn
	6x7oT+lcvEr+OEJte+tX8fJdzvzzXr7L5TcIZG40G9v5VaisPvNaTj9Bix8px4tnyaCH2tDUGe
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801781cf.61.1797360717582;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
X-Received: by 2002:a05:622a:a10:b0:55f:bbc0:7d22 with SMTP id d75a77b69052e-5603dcfe130mr4801271cf.61.1797360717104;
        Tue, 15 Dec 2026 10:51:57 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54046a6c0sm647788e87.81.2026.12.15.10.51.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:51:55 -0800 (PST)
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 20:51:43 +0200
Subject: [PATCH v2 6/8] ARM: dts: qcom: msm8974: attach the CX power domain
 to the GCC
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
Message-Id: <20261215-msm8974-usb-hsic-v2-6-f0ecf46d43bb@oss.qualcomm.com>
References: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
In-Reply-To: <20261215-msm8974-usb-hsic-v2-0-f0ecf46d43bb@oss.qualcomm.com>
To: Bjorn Andersson <andersson@kernel.org>,
        Bartosz Golaszewski <brgl@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        Stephen Boyd <sboyd@kernel.org>, Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-clk@vger.kernel.org, linux-phy@lists.infradead.org,
        linux-usb@vger.kernel.org, Peter Chen <peter.chen@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1032;
 i=dmitry.baryshkov@oss.qualcomm.com; h=from:subject:message-id;
 bh=w2ar7sVX2fplDj3CVG0wRsoFIgwzNUFpbYWyRB/PA5U=;
 b=owEBbQGS/pANAwAKAYs8ij4CKSjVAcsmYgBrIYw+PL6v5zrijEbQGps+0bD9bG/Ojic13XC3H
 B9gR8JSq9uJATMEAAEKAB0WIQRMcISVXLJjVvC4lX+LPIo+Aiko1QUCayGMPgAKCRCLPIo+Aiko
 1Sd9B/4haE1/JkLF0LHNv0EHjHSvd/NGyxwSQ63SjtkUqWgaRR52xlcQmG4argla0+zu7o8AKuK
 f+5Esb4hR+SF+Z/UkWXMgWzKcznW1E/NLOmEUYJqIcMO1h2MQREvzUfwGfp2yPHMXKFwGrWAGGM
 afl6xSgC0iAD/hZz9yDoddtWk5bAbJJCcUogXBoVy/3BgBgio3czD3TyjXGEK7qPas7EFB7btuM
 GYUwIJ/8Pv4r508mLXhjGv9XO5qv6Ivf/b+HPnmdDpXPu7YrL21ugKU5XMfAH3pw0sL9ZisQ49Q
 FXqnSQBP5JEhtpQoBe6Kykie1OPykMlcopJbMGj6CBsWe1uo
X-Developer-Key: i=dmitry.baryshkov@oss.qualcomm.com; a=openpgp;
 fpr=8F88381DD5C873E4AE487DA5199BF1243632046A
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX3IW2wY1wGsYx
 gvWyeu5/tkJWHzqY6H3d1gm3vSGR2hJTIcLzLgjOd5SKlLlzZVgqpSRfDM8TndbA77xZ7GwblGB
 gmN1LIw5H/pVqGaPMb4koRJb4c8wrOI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NSBTYWx0ZWRfX+THTMJh2jsQf
 NODGyvZe0dZseEmgnZDqbA/MeIloIFi4Xgao65L27xfyMa3H6oP/zyRGdS5SrinQoNAt2IuPXoj
 7XXUJO6U93RgLat/AtsDnDVMwIcDvc4HynPH6COmKu5um8x10x03NI55QqA7gcMh5dpSyjBa3r+
 YiHEX2O5x2A1aFyPDZm6/8ynK4XbSXpaYtjZ7W39TulOnWrtdE+omfsqakBOu05bnmEHggNK2t6
 oUi5Vz1s2b73NPBqcH0oYEO4+n/9r40KlHREsdcmmp5LOmsTYWDtD9m649uJ1ngK0w3mxCdVmrp
 QcjQasqHbB2x5ZDeejz0MNVhGJwGtU/HQNsVgxJuJLpVeyOSZrGxukJus5gnJPVi8IWRsYNMUth
 NqgQc6Ms8uRjlgZv32d/PhateOISNjVk+LNekgU5VYKxNl3I1dkpJjqpOWBY6b0ZfPpI7IW1gRL
 rgRH7hhL6uZsdQKloBQ==
X-Proofpoint-ORIG-GUID: kxFISvCkbhakDJ9nlLBuqkEw0mQVnX7s
X-Authority-Analysis: v=2.4 cv=Cukq4X4D c=1 sm=1 tr=0 ts=6b218c4e cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22 a=EUspDBNiAAAA:8
 a=EszvqpDiBnmCf9ad25UA:9 a=QEXdDO2ut3YA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-GUID: kxFISvCkbhakDJ9nlLBuqkEw0mQVnX7s
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 suspectscore=0 impostorscore=0 bulkscore=0
 spamscore=0 phishscore=0 malwarescore=0 adultscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150075

The GCC power domains (GDSCs) are supplied from the VDDCX rail, but
the GCC node carries no power-domain link, so consumer votes on the
GDSCs cannot be translated into VDDCX corner requests towards the RPM.

Attach the RPM VDDCX power domain to the GCC: the genpd hierarchy then
propagates the required performance state of any GDSC consumer up to
the rail.

Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
---
 arch/arm/boot/dts/qcom/qcom-msm8974.dtsi | 1 +
 1 file changed, 1 insertion(+)

diff --git a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
index f427c92eebb0..4c7a46e92d13 100644
--- a/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
+++ b/arch/arm/boot/dts/qcom/qcom-msm8974.dtsi
@@ -1193,6 +1193,7 @@ gcc: clock-controller@fc400000 {
 			#reset-cells = <1>;
 			#power-domain-cells = <1>;
 			reg = <0xfc400000 0x4000>;
+			power-domains = <&rpmpd MSM8974_VDDCX>;
 
 			clocks = <&rpmcc RPM_SMD_XO_CLK_SRC>,
 				 <&sleep_clk>;

-- 
2.47.3

