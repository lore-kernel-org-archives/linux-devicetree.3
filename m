Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323504;
	b=kgbiq1tQEIXTdTbbHwUmQpgF8H+wCU+Ybm0KX0QKE5TfMTlaAewa4d0Yh3lrOlpJXO40
	 Mg+Ez+aB/aj/gzuPrG4GEBgPEzfVU1IFKrCqeG+QLWMbmYs5iknriLSX9BqVf/4+SuHub
	 9MoQTFNOJUo4eK/nEYLdTbRZPVDp//uTJuTZhA5NocM5P1OP6rc0+do1CcCC29uQguGtn
	 6JW7ybZawvJ+KYReXUkJWWej1g9e8PWhXsxLFDTN9nkNil5ri48Hgdn71yz5ZB1jHUjrn
	 7j9ZNsS9+xUcY7KZb4Gcd9l3pAJJ95KX3m8vkQwD+k5HKwCAMThOUeocm6rEDNz8crg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323504;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
	b=IrvhJJYYeMqrruHWOGOUoVh7p3FGM+dD1DfmGP4OfcP8jNqaoAK3Hex8FPZmzx7vqarK
	 fypzaoqMYhR59dvFtKfaK2qbWvAkgcapySLDau9KGmuIWeZGk9/ssLksa/Rww8R2ss6za
	 7/PEotuWPOQwhdJlxVMkqcyaGJNHRH90nSzH7HNAJXCZPBa/NR84ipCBhxTOr33kxwfuB
	 bL3Yh/EUnZdy1mUhfF640LTH8dQYA/C7UISVgZcBPo43LZNhz3fjwyDvaR0SUdL5XK3D2
	 zXm7WJaOR+53dVn+eG88IfJxL3KF0C7gdBGalpcbMRldtlRyVaWJWOSsXbhLG5xZFYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZkX6ri7;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E0DD606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:31:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E0DD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Jo6qhziu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=GZkX6ri7
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BF3GKgo2763124
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=; b=Jo6qhziu79O50YqS
	ZE9vfqt5Gaf5zvcrZIez31cnXoeA3mCwOWEwjSsBNcNMQ4NdbmethzcySyHkW1EG
	P6U3qDnCatTNQuKhFUzVD0DJFHHv2OoMmsjRAEpko/mfvW3XF95UQGK1WD0zLnXB
	uLL4i9A+U0ao0vpYfDsewKSsTY+xlhjF3UR9mmjAiLq7SY/OZtQ4h0Y9K55boBkn
	dUBF6nFCcbYa4qUkGHwNgMrZB9Rl8LcC8bLsxlYlOXFnzhDQtRihlxF7MS9v0Ill
	n8K4cSvTbr13fiuQa/eE9fAASWjOZ3fQm//AmTK8RkqJ2NLVqxMHWwl34j9gKZlF
	er7vnQ==
Received: from mail-vs1-f72.google.com (mail-vs1-f72.google.com [209.85.217.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjr5sa6uk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 08:31:43 +0000 (GMT)
Received: by mail-vs1-f72.google.com with SMTP id ada2fe7eead31-7cc2c798d76so9466137.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 00:31:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797323502; x=1797928302; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=GZkX6ri7kJWL8JJZBfVraygl35b3iSCIClO/zy9T+xOyr0GpWRELcrH27QVj1CWvHl
         BBl1yB6/UA8de3iGRsfcRMMpex/0zEYy4Ie51Ko3Gr+3M1hsIOnCd1H3FQxpcT3n8FmR
         G34N4glL5/iYcRx4NiViR2rvW1hRniZ2OVj3JVV5grAlc6xAXbAFqpqSOeuE9Tj0DIGd
         ZC8nz14snjaHlYCiL6DpBJ3AvLc/OsVx4y1q+g/wbUJrvqT9jnpHwMTzSvlgO+Tg1K3S
         A1f4TQgIxL3FjsgcoKiN3Z4nLlkK/iDdIv8A2yJMspvEiiJoTrnFmvvbIEFholxvNehp
         owiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797323502; x=1797928302;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/Mp1draI+RQDwcL65oyrE/eLSGoqX0XsUInAs51c4po=;
        b=ziW/ap22NpUlF2bL+jjNAUy67RHPCXUe6KpDb+ZsdSpbCVnYDOCBxd/shQ/2rj2L9f
         DmVoa1EL9M7XVXOCPew6Er9IFHZGtd3wdPbcR0ml04v65BvyfBYztytSeriZjwfmbJxq
         SQNjJnXdvX0dOKpimV5Y7qwzlvIJeQbeBQ/9eHynE5rTKi3MFQuY/OTKy87szmFpidlA
         NUQPJlnbjpMsi7ejNaGdX3p02kye13KAvZoTfWno5HRNMYZGUZ0D2CWDCIhRQsIsm556
         s5fhJE6cdpSVQWiLUTlgmwst+eVwLCJMwMXmxl5t5/UbmUf84yLGG6oN570kruPlx/4V
         2ZCQ==
X-Forwarded-Encrypted: i=1; AL+hErH4XqQoAPR0cSnfv5WI8fe/RfZtwbckdqJnkRPi1OFiVBcHJ6tsxKXm+8gbRM5sBwPkvsev/WQ+u4nb@vger.kernel.org
X-Gm-Message-State: AB4q+uG30ZL9AZCfkTGdpke7kgJaK4n8htfTwLxH7VptpcSZsqFRmvO2
	w0njDQRZYl/XSOCiPKjqsUPF1L93mzlV0ztSveAJtu4hzUx8nQWyfkRNZ4O6OmXDpBRJqvxPMeL
	+uoLruh1TRDZStU5Ww0Kz3op02JAtr2IocHVJZz2V1LrZJWJXFgVXqLHr6NRNM8Rr
X-Gm-Gg: AZFdTZcauPPykX+/JHugcCVrWGZZiPirCX2XJ5JhfAYisT5zsQ9o9A4XNiDuKvOD+wX
	v7jtciutx+dnr+GC0Be/AOczjO+zIZxvVIObMeNVsmXVOTs2s1jmbW9QIR+MvzMbNUx8qBAF9fA
	jISUQ/MH+BYRwQg6qkF/88P0+yDCWWD6SaxyZRKG1prXeJP+4ELyJm53iVAQTAXCyhw92w/TGlN
	NuiTAyl/T63MchsRaXAkOnoFtpo3Cc+knF8qSEw1Bpja4DWUPily8nUACK1gZLmvzZnmqlg00PL
	FfOnwZtnYyF9Xbya2XxHqTW37bc9augvbqtmXtMwUbgwEgIRZSzuEZdzF/5VPIj2Bz+rammJ7ix
	DBVqel6UX1SEJGGQ+tS4ponTIwZfplbN61Xs60ne+COCvP+3lV6lgN7c5RWt2VI4/l9tBhyM=
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355798137.1.1797323502653;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
X-Received: by 2002:a05:6102:6389:20b0:7db:228f:226b with SMTP id ada2fe7eead31-7dbbf0dbc2cmr355777137.1.1797323502220;
        Tue, 15 Dec 2026 00:31:42 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805f0f282sm457590a12.23.2026.12.15.00.31.36
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 00:31:40 -0800 (PST)
Message-ID: <35060222-90ce-4c7b-bf48-5b939bd61ad7@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 09:31:35 +0100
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
Subject: Re: [PATCH v5 4/4] arm64: dts: qcom: shikra-iqs: add M.2 Wi-Fi and
 Bluetooth overlay
To: Linghui Wu <linghui.wu@oss.qualcomm.com>,
        Bjorn Helgaas <bhelgaas@google.com>,
        Manivannan Sadhasivam
 <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>
Cc: Lorenzo Pieralisi <lpieralisi@kernel.org>,
        =?UTF-8?Q?Krzysztof_Wilczy=C5=84ski?= <kwilczynski@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Sushrut Shree Trivedi <sushrut.trivedi@oss.qualcomm.com>,
        Miaoqing Pan <miaoqing.pan@oss.qualcomm.com>,
        Hangtian Zhu <hangtian.zhu@oss.qualcomm.com>,
        Shuai Zhang <shuai.zhang@oss.qualcomm.com>,
        Cheng Jiang <cheng.jiang@oss.qualcomm.com>,
        Wei Deng <wei.deng@oss.qualcomm.com>, linux-pci@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261112083355.3884737-1-linghui.wu@oss.qualcomm.com>
 <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261112083355.3884737-5-linghui.wu@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfX4RqPQv4zXlCk
 hyEbk/85k+SJmHanfw9wn4mZtuSouwn2KfGlK3Oa/Y9XRz5Cf62Pm8q0li+CYUSsqMGRXj2iHvp
 Jpyi1bzU671FRMfA+rDJSrbh66v9ww4=
X-Proofpoint-GUID: YS2_PGH1tHcTQKA7c7YnpGvyNjiDbjKN
X-Authority-Analysis: v=2.4 cv=N8S8hG9B c=1 sm=1 tr=0 ts=6b20faef cx=c_pps
 a=DUEm7b3gzWu7BqY5nP7+9g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=m0GooqhY6AUxzO5ot4wA:9 a=QEXdDO2ut3YA:10
 a=-aSRE8QhW-JAV6biHavz:22
X-Proofpoint-ORIG-GUID: YS2_PGH1tHcTQKA7c7YnpGvyNjiDbjKN
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAzMyBTYWx0ZWRfXxtWDV3rkt8qU
 qC/nEuh+oQs7r8/zPMhaNLxGi1li9TAkCx6FrRQrByUbahPdz45Fw8gUP/POZVTfykJ71VnsV+J
 3ucYT5d5PzpGaX64H5f8nkjX6JZ4l/I4muxhYsjzEBoYyH3Xokh6Ji3Auem0SsJLWMEpJ50kLtU
 fpvTY/qV5RfMePQEYfjnctgIAcYYG2cRybPoJM47DJmR08yFFD5CSMkBwXwFFy1tBgu3cWcQwbi
 +DsvOCwM05IUCKsIzLOn/J6UbqULHc7SYPYBo4rDsG8/doIXomP5dsVusPY16Jf8eHUALj1YuC0
 84FK5fnmAw7sCJEtu4cknyLyPzn3aE0GGlVoiDzIiAZ4Hlhl+0zqAeyuGbq0dlyf8Ba+1JpO5Cs
 54JiqnWCoOLssfHg7vtbOUjtxlxbyIYIXXfJrT0ZYICI0ynNtDzIJfbL3TX/9rBM/S93EHOm6td
 BxIdlObf0ntzqTEj31Q==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_01,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 phishscore=0 adultscore=0 clxscore=1015 impostorscore=0
 lowpriorityscore=0 bulkscore=0 malwarescore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150033

On 11/12/26 9:33 AM, Linghui Wu wrote:
> Add an overlay for M.2 Key-E Wi-Fi and Bluetooth modules on the
> Qualcomm Shikra IQS EVK.
> 
> The Shikra product design supports either the onboard Apache WCN3988
> path or the M.2 HSP Cologne path at a time. The overlay describes the
> board after hardware rework selects the M.2 path. Disable the inherited
> onboard Wi-Fi and Bluetooth nodes when this overlay is selected.

You can keep resending patches all you want, but if you keep
ignoring comments, they simply won't be merged.

https://lore.kernel.org/linux-arm-msm/3v7ya2xot7tjklzw2docgzt3vq2d2lwqxnaiux3ehjqg424rne@ealrgump25o6/

Konrad
