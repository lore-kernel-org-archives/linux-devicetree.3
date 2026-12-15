Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338047;
	b=x4GqC0WobYlxSnh9fTHnAN28SAdDkpZMl/FKZnlYRS5Xv/JhKyjGz1eqlCo/esIu0mod
	 toVftVodXycGfMUNGwJhI1GXrfJ7r5X/m17lN2Zyf5//Ki/0LJTMeisePI4babugFmqyy
	 MuccJQ1XTLvYql/QaarwnzB2qDJnIfZ4XT9oMzbTizKUDCPyxmqCBq+P6eWq1dDsUioMW
	 Fznf9JBTe/oHq/q5UEtuLIN4vDo3qupSeWKippZZLYScrpHjDV8ECqRDWbjX8/3ZfghDF
	 3Z9BoBrOkuLQWqebow6e3xRNuK41FLk/Q/QZeLqNogqJ7+r3gLBJtWOtENgT466XrRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338047;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
	b=viNM1tRpXkoDOEohzPuKMyv8WlR6iZUFgVE25jXqLGsaivY938BwhVXJ7XfB3dd/Iera
	 eNIRjNQnA4dC5QTdKdWAvRLhw2lVUqJJi2h9JIFECEnKMdIly/XNZ0ESXiBVxfhMMgaJP
	 aU2vumLsgtrn+5C51cXQTsRf5s1aKo+Mp0lI9jZJm6vw+gk1mEBm/F6nLSDoLtJIGXb7f
	 1JVMq06LtvhZ+o2hiQ39Sr6JosUipFTbc60eQUgWu7mAR++i8bafb4kdXVuCKBBM+WmOZ
	 DR68nYF3LUyNQUdcQX11jy85MbwOo6HKmEjPOj7sI5DSQ5r8dCvIWO8eDR2/Hz2qxcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A62BD606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A62BD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=cZUNDu9s;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GhHsQd8o
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF9LAiN726361
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:05 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=; b=cZUNDu9sffzqukgz
	BdDHqVS8aViBtw7sMR7qc0qh3SChL6j/p7/rb3rdwZOtagOfDv44i96kSfpQabM2
	shgwSKEm0b+mQGCUx/O0XnxRUY5+jp7EuMYWMAerx4NmcXrttS7MSztz0v5sU2rE
	4rJT81FtulX/b2S/ebfMzP60pGh1NbJgA9tDFpizd8S1sIElXbKJ1mdMVuPKBLGH
	XaB75bErEOSRfMQrlTnwuFxKkI+FHxylKHfV6q1zLmJiTK9JZ5rhVfPOYk3nYXFP
	kt/uVHAbjkMdzYM8O+k3JcKYQ0haPzrjtJAZag04dg6UX6LN/J5sYH3KDWRxKYxO
	M6JpQQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjtuhtsbg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 12:34:05 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1a4053a0eso10539e0c.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 04:34:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797338045; x=1797942845; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=GhHsQd8ogtwNhB0+g+Kob+lCPloeqwiBPjvBn/6DbthEs6mQLHZ48WZ9n0Y2egTyrI
         qGqxWca7bK6e38sqqFbPCXI+zlRxKKzLj1RGD/efBelMb49dB8QC2a+/+zXBlrL1cbwJ
         hAgs1/+Il42r/w2pb3WZdQWjtkQ3jfiUD6oldaDTv3QD8ke2sg9/JBq07nIL9XfdlUw9
         vjWNV3KXtRVSVawfF4L14Y4oZfH5Q36f2dgjPpdVHvFoGpo1sP732HEstb6I9jleLHcx
         kD1AO8sP72ZS+YjqWEOIVVxK0RF4/fIsFyyrExS/8kPMvjUAzrzVlh0pC8d0VM/pOPll
         ptsQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797338045; x=1797942845;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wEfRx7iJeyDWW0pTBEiv8wkMlrg+lesyeZIDARSNqRg=;
        b=YlkdEibOeLinaSyXETA11Wb+AIYOh5jWCJcmVLQDXSq8i/8jEJqljtrSoSUN0yQfo7
         AmLjGYYB1SDm+OrS1zxthRa+raa8rJD5zM0VfX7nLE2jxoj74KwBAJnea2GmUrq+0lVL
         s8JJL9/iVH7Bd+4vuXcupVoaCK82xCw/VnRyNXKaCyNtpCzu0WVRid4IsNdC4gJPnX1M
         kbE3Mb0Lsjfe4yi9TFlth6z9rX2UDVQ/SstS+eUPmtBeo0vyl9oyCVVbXJZU/l/u22R6
         O5EBuUjT189KwPWO6VAHPiDdJUkXqY3TsnQLCyklmfsy4BszOC+xHd0Kh4e+eqOv8MN5
         FEwg==
X-Forwarded-Encrypted: i=1; AL+hErERizZ9Vpm39HuctknetajCdNa3cAkcIPVVvqRTiimHkKthpKj26LswJ6XVyzcO027e3iefGFvihnrL@vger.kernel.org
X-Gm-Message-State: AB4q+uGO7wd+l2HNmEOCJ5dago7xg8SjfDayVhJ9OmBOddzAH9J66V13
	pa34TyOCMsT1UsIQW1nnKpeNt25wG0j3zEqg+KwF9qwqNjgYItrm0g3MBB1s6755nfyHgQamMH6
	ac0SAbHaHLGOlpeHkQHkGZJgrabmfV11lk64b5GFt8rIjRnj4neePFvAlMTp+TWfn
X-Gm-Gg: AZFdTZfHwdcm6zhDcdvl7flXPiBZnVTYRt9wBYN3yGTENDpcAfYcy16oyqQhFbY7911
	NOApK38m115Unv5Sh+6yLGf6V/pJvMgi/e4fqS/XmfseKJ9aNMqwoy1TSYWIguGc4PQAAZEwf5G
	QC66ZAjYU4xo89OUByq6TrULMw/pZPtMKkpBjzQ/rF1bYhKzbfc2DBndrZSE+GIByRSUvlOv7o4
	dwgCWUPRGQ7mcipTV1otUeFJF2mVMSA6sglRX09+JUf7em627YLQh5roFvIbWLNzHFl3gmHDUiD
	7ikCe6ckSRNrglHQLGE3HByfLOhURcg8vBiOxlGvWwjqa108FIlApSnUhkytaKapz+Pydu0zZLU
	vQDpl/GsPgmLJHMqKVpQVE2nHrkGxFN1yl4gClPMgZOGAwGuAgqYaZsPaRNM5YOPeSs9hCCY=
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564688e0c.5.1797338044750;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
X-Received: by 2002:a05:6122:6857:20b0:5cf:ad27:3a67 with SMTP id 71dfb90a1353d-5f1a182e933mr564661e0c.5.1797338044324;
        Tue, 15 Dec 2026 04:34:04 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56578d478esm53346366b.79.2026.12.15.04.33.59
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 04:34:02 -0800 (PST)
Message-ID: <58abd2e7-8e0f-4726-8005-2de95cdf8006@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 13:33:58 +0100
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 4/4] arm64: dts: qcom: glymur-crd: Enable HDMI output
 via PS195
To: Nabige Aala <nabige.aala@oss.qualcomm.com>,
        Mahadevan P <mahadevan.p@oss.qualcomm.com>,
        Andrzej Hajda <andrzej.hajda@intel.com>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Robert Foss <rfoss@kernel.org>,
        Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
        Jonas Karlman <jonas@kwiboo.se>,
        Jernej Skrabec <jernej.skrabec@gmail.com>,
        Luca Ceresoli <luca.ceresoli@bootlin.com>,
        David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
        Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
        Maxime Ripard <mripard@kernel.org>,
        Thomas Zimmermann <tzimmermann@suse.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org
References: <20261215-mahua-hdmi-v3-0-be6111fdcc8e@oss.qualcomm.com>
 <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261215-mahua-hdmi-v3-4-be6111fdcc8e@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfX6gLynnkOfILF
 dOmHQPMpTVb79O7Ix474HwL+fLKNO5VEEydhkteIE2aUzwGelhVJxS6lTSlaKigs7yAXp7Z3d21
 DTk1n+sJIUXQwnPNs+BUGcGAxmJ5efbPlf8xiwxIXeCnpabgEMzrp/i4BO1G9gUOH27VWM/OcAl
 /BNxRc4YIFMSLMXKulP9BOAux8AHjn+4sKAkYOKGwp4Qw21ieRKEE8v91aFKSg+AGcFKsd2yTgy
 C1JN1/QJjT3Puy+wctnPGTiF/qWyOdVuEWR8ePwuozDVSAD0SADK+dnIgnuNHQzeI9D0huK5dsR
 MU8XO2FCJmG/xshEniutLteMS0uyi5tK8RW0ijIvi1eFXZIQ3hjfHq/bkoISRbDE5zhyybXBGmX
 oqsXqjCX6mVKvte5SvoKKeha7IY5/SGSz9YY/WfOZOXxUonblPvucrFpibtWmJc9PsnYe70QV0Y
 GA9IF9J7ECYNU0g4BTg==
X-Authority-Analysis: v=2.4 cv=KZ5HIgYD c=1 sm=1 tr=0 ts=6b2133bd cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=c2b1m3NVJlNk683j4LYA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: mwg6JC0moH7Ig8oOtdfNUqd1pwQ0aNg7
X-Proofpoint-GUID: mwg6JC0moH7Ig8oOtdfNUqd1pwQ0aNg7
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA0OSBTYWx0ZWRfXzh+I2IuRCseV
 YNJ4A0tHnaMDq92k2aa7ZxA2evIdzXSaR5FMphuAVuse2QQUYvwwFrunlg5oSS704L1jE5VeQod
 IgGV4XYWHuG+qbNOn0t1MXiZOa+awBE=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 clxscore=1015 malwarescore=0 spamscore=0 adultscore=0
 bulkscore=0 priorityscore=1501 lowpriorityscore=0 phishscore=0
 impostorscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612150049

On 12/15/26 8:12 AM, Nabige Aala wrote:
> From: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> 
> Enable HDMI output on Glymur CoB/SiP, Mahua and Kalambo CRDs through
> their shared glymur-crd.dtsi.
> 
> Describe the PS195 on i2c13 (qup1_se5, GPIO52=SDA GPIO53=SCL). The
> PS195 GPIO11 is pulled high on this board, selecting I2C slave address
> 0x48. Add the three HDMI power supplies with their regulator-enable
> GPIOs and pinctrl states.
> 
> Connect the four-lane DP2 path through the USB2 QMP combo PHY to the
> PS195 DisplayPort input, and wire the PS195 HDMI output to the HDMI
> connector. Add the GPIO126 HPD pinctrl state to glymur.dtsi.
> 
> Signed-off-by: Mahadevan P <mahadevan.p@oss.qualcomm.com>
> Signed-off-by: Nabige Aala <nabige.aala@oss.qualcomm.com>
> ---
>  arch/arm64/boot/dts/qcom/glymur-crd.dtsi | 147 +++++++++++++++++++++++++++++++
>  arch/arm64/boot/dts/qcom/glymur.dtsi     |   6 ++

There are both 2USB+HDMI and 3USB variants in the wild..
I'm debating whether we should go with a DTBO or a full
matrix of [glymur, mahua, kalambo] x [sip, cob] x [hdmi, nohdmi]
DTBs.. anyone, opinions?

Konrad
