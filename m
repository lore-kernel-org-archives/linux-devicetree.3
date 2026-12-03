Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796304591;
	b=rXKyvu2xDwB+OE3XjCh1M+7GaYj9/7Jj20kKgad/l3r28FUjY0t8OV9+KRfUdBxBYLAp
	 QEQPwX9NCJ2wCZARyqy/0iSR48osPJB7hIcnMs8rZ13/gvXu44R3Ek/YLq2U4absPjnXm
	 Tl8CLy6/iwBxqz47W7ugamuerVwhOnbA2jyC4torjPC0kV6HfRqb0yIXNZIg0zk8Sh3XK
	 H45/zMsMSXotQ7DAfj5R28o0t1wI4j6Jz1tLgpNEamcfO9Tvtjfb+BL7jFB3YKM2e0tDd
	 roUv+Kxd+MFenTqe55owB4Wb++VjxxZR/Ekv18ZdvxlPvEc0jNeVjq/GP/KfJOV2oBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796304591;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
	b=mPYFOJJqTyV7izqdsShTd8O0R1ZPWXWtckkxqd7W3NtQBJvnulAV6yYFHvR9YUwlItfa
	 mZuR97oak+QZrl6Dt1GuJKWr3s6L53+zFEqgkvsjgPWYy2wuSfssqYhYGS6gzywTgTiTL
	 HJd3FogcxWbxZSNB0V7S1WrAlo3gIzdfrg0FlQ9VMmMLyhHw4u6F/vHxSOOHpLqP97D31
	 Zu6Fiwd/VZyd20dNMFEh1RvUj6EmTX9LRDEoQTfwijbEoi3//ZNTzECYMAiGrReRreWt5
	 /kzzC58MpxL7hwLnVVfnMm4FyXGJBVsDV6m5FvtMpT5NblWLmsYtEHPJ80Mhr2x4GJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17480606A332
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 13:29:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17480606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=D0Cpyu5c;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=DdG0z1Vi
Received: from pps.filterd (m0279863.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3DGAYS4014715
	for <devicetree@vger.kernel.org>; Thu, 3 Dec 2026 13:29:50 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=; b=D0Cpyu5cYcUd4Xni
	TCjTkbn0/iDIczwwid+GrRoNy8qHS1U0pxjqMyfAh2nErCT8ljO4z16yE2nta37J
	pGEam/zEUkrxb2SSg6OZH4hnKohLbWdeEIfa+ciGat+CAMfcbRrhl0Xyrazt/A7J
	E51Z0Df5bZYBGiu5nIZiNrVU6ulSSMpI+7hmRu0VsyCDP6Ov1PmrBTlFXuNuzUVi
	Ovg7ruEwpNADo3yOu/4787ocWtxE1NLw6PtqDpQL+MbZMeBdsA7u/QCaoQ4Gi0I8
	0a2/IIzx0euooH9rjr6rWjIYqrWXKCjIooJtUcvcwJ2vDsEdF1k5bUXdXVUtpYYP
	F8i9tw==
Received: from mail-qt1-f197.google.com (mail-qt1-f197.google.com [209.85.160.197])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jb4c99f0e-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 13:29:50 +0000 (GMT)
Received: by mail-qt1-f197.google.com with SMTP id d75a77b69052e-55cbd8c22b1so23736761cf.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 05:29:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796304589; x=1796909389; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=DdG0z1Vi4aamcGFQJ/0I2Poo9V1Lf0Mw3yZ4azVFfwdltdwxhP/qsCgzVLwFxUkKH6
         aPC6a1URfbeTGNbHdxMKKjk/xaf/EhuX6EI4ss/oWrME6iUb2hcsNpUmYg+L9BEsZNq7
         tdCDO99bpnPj46194KSCRIiVGJ1FbH8ELnsjy4mwFgrhoQfjpIlsSft7PrseZxBGkfXl
         9fhguGGGYL2vlniq5OKVgPye9D1HGpUBx8kOoG5iEYdvIVptPeLCm3beedNWlMiha4eE
         sZOXGlTqEr9BShQ8CgmyHk2MNfuxCcx4ZrBSgen6co9XG160+0Kn0fWeGDgvqqdltG8R
         gaZQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796304589; x=1796909389;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGPss+bTDg/pn7Exho/fKFgJGje2rDs15e/Lt2VECPc=;
        b=naCz3823SDuh1atthaIdQZb2xbvM9eojf+7bfuOS64/D6+qurC+gsiyBk41704RPkR
         zHek69prDDt9psM428Spik05bGW1I8Zz3XUXiOs3DdABTGSiMM4UJXrjcljNZIlOWzLO
         jTUDwStd/MFmxoNfGrR8PIQs1/MFMmmR7GEcgqe7uNtPS44GN+OAE4tvI1pQnCj99Ih7
         rJKjM+P7uWk7ezIFhCwagajdzCKT5H6wRO0D+Ip7gu8haDX7fAPUka4QgjlLNyKsF+zO
         AaC4018htb+DhMJtk4jzrFLFbpXpZGiHE8II/lMf8MJf/kMV784LKDkpIT4cE7Ugci1C
         NpAg==
X-Forwarded-Encrypted: i=1; AL+hErGxtAylMs8lyndiHa9XVJwQBG+jQ1/5KVbLWw0iY/yWKJ17Y3qjck6wdwZ3ZQ2/R2ViAI4n5sDaDA+o@vger.kernel.org
X-Gm-Message-State: APuU4Z9ipkt+4TucC3P1O5KjEXO9S6kGk+H4FD2s5ljmTYkNeMYCu7p/
	tp1OIxFRZYQ/uLIIhwBrmdKn+VySBG3VmZIfqU4cc+j+ETtbZ6/I6h/L7F9LUwMiwK+2J2afnDe
	FM22uooJIoZ2lD+gts2Lv/sRn7PZ+oG59LZjEdXuNtRT8iYaw4dljBOdBe+bjPPih
X-Gm-Gg: AZFdTZfCDsDa57sCecwKfrxbVXE0SEP5Tt9sj5XxeOfwqnGG626hkayBOyKrGrUjDzq
	LceRgNAKC5NeUcewET2x+ho+/MCS5kzn9WttCF1xtbJyDnW4Iep5h3cWNrPHqQ8c/l6Z/bULz01
	aitr+N+zTj0x5FuQ6/COV4Hkuf3NcHvN7QZ0ZqpMhLShQ8QvztD41v404PqKwedYDfy6Bg4LFvn
	PT5wM0FUf0CPbCWbl2EsYFFFZqqlERf+h/3vGwyEWHwB41j+oskoGdzmDHDn+JvG8mgb+FQpfQW
	D+K8tvr5JiIOkDoUWtqvcvMHBbc+GNgzihGQwb/IVcyZgCj2KUzNMnpycmo5wR6FAw1x14eb5qA
	QWpFXyEoHm5uWdA3e/nMzLnntr7HSJmyb9SJnWz1sP3oyVINDjVwjNbbe1lv7UiHKTugOeg==
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981741cf.3.1796304589374;
        Thu, 03 Dec 2026 05:29:49 -0800 (PST)
X-Received: by 2002:ac8:4912:0:b0:535:f9db:3b86 with SMTP id d75a77b69052e-55e2ab0c37dmr24981191cf.3.1796304588852;
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513ae68788sm1468977466b.29.2026.12.03.05.29.45
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 05:29:48 -0800 (PST)
Message-ID: <a58a2278-c682-45cd-93ab-af2b970d7b8c@oss.qualcomm.com>
Date: Thu, 3 Dec 2026 14:29:44 +0100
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
Subject: Re: [PATCH v27 10/10] arm64: dts: qcom: Add psci reboot-modes for
 talos boards
To: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>,
        Lorenzo Pieralisi <lpieralisi@kernel.org>,
        Arnd Bergmann <arnd@arndb.de>, Bjorn Andersson <andersson@kernel.org>,
        Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Souvik Chakravarty <Souvik.Chakravarty@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Matthias Brugger <matthias.bgg@gmail.com>,
        Mark Rutland <mark.rutland@arm.com>,
        Conor Dooley <conor+dt@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        John Stultz
 <john.stultz@linaro.org>,
        Moritz Fischer <moritz.fischer@ettus.com>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Daniel Lezcano <daniel.lezcano@kernel.org>,
        Christian Loehle <christian.loehle@arm.com>,
        Lee Jones <lee@kernel.org>, Ulf Hansson <ulfh@kernel.org>,
        Pavan Kondeti
 <pavan.kondeti@oss.qualcomm.com>,
        Abel Vesa <abelvesa@kernel.org>, Bartosz Golaszewski <brgl@kernel.org>,
        Sudeep Holla
 <sudeep.holla@kernel.org>, Andy Yan <andyshrk@163.com>
Cc: Florian Fainelli <florian.fainelli@broadcom.com>,
        Krzysztof Kozlowski <krzk@kernel.org>,
        Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
        Mukesh Ojha <mukesh.ojha@oss.qualcomm.com>,
        Andre Draszik <andre.draszik@linaro.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Kathiravan Thirumoorthy <kathiravan.thirumoorthy@oss.qualcomm.com>,
        linux-pm@vger.kernel.org, linux-kernel@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, Srinivas Kandagatla <srini@kernel.org>,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>,
        Song Xue <quic_songxue@quicinc.com>
References: <20261029-arm-psci-system_reset2-vendor-reboots-v27-0-fa4b3ff1359b@oss.qualcomm.com>
 <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261029-arm-psci-system_reset2-vendor-reboots-v27-10-fa4b3ff1359b@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=HOVWhYtv c=1 sm=1 tr=0 ts=6b116ece cx=c_pps
 a=EVbN6Ke/fEF3bsl7X48z0g==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yOCtJkima9RkubShWh1s:22
 a=EUspDBNiAAAA:8 a=COk6AnOGAAAA:8 a=gQIYao0s7bsbNDOa_IgA:9 a=QEXdDO2ut3YA:10
 a=a_PwQJl-kcHnX1M80qC6:22 a=TjNXssC_j7lpFel5tvFf:22
X-Proofpoint-ORIG-GUID: h05-4H2ZSmf8OQIgcTx0MsbS-RAXF-i3
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfX2Zz4uyOdfLmA
 NTiZSyMzb5dl0js0ra4Px8hTzxBNUiycGkK1g7oSi7v2tIcPi66u1xD5o9s4t3ZeKvf8Nf0V6sq
 gKXU6sb9V+0xGYHnNXoB1k4RBn8bL2VkdbngF6jswl8YPY4Zlq7sTj0blTsQsc+t9hfHmHoo2dP
 PLfW00JigsXQ7qtA2nhju/bu9CsrhaA0kH8Ubt8bdzphomSCOCfLmocIABeCfnUC8Gmw+HHkgpm
 eGNb2s3emEefhFupHZ6ykCN+NTEBM1y1W+pIy7Zn8Yq+EvxkdUYy7HCA61g/paD4oqXkd4GT7VL
 MuqMrUsbh66OmCByzj9LJ/X6DK8ThdEsUG1PxjclSLH55Y6JoDqL23SKtfEsfPmUws6q3oGDJR0
 wlMV+sraOc8PLNjQqxWgPUlwgEVESfzz4R1ULcNKuFRZxzmyOft3nohzWmbFefoAMFV4qQIJoh1
 Y1zSIeSSpoYFDBljY4Q==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA1MyBTYWx0ZWRfXwu44hJUx0jzs
 E/W1+xqH6R+gs7Z69C3aKuQPdXYUCN/ilkb2DDHAwB7eadvbmdDfEeT6e9U7O7qcHCisBrTeUtz
 a/gp1RPpV30WYqnH/+YX8qMDizlnWh8=
X-Proofpoint-GUID: h05-4H2ZSmf8OQIgcTx0MsbS-RAXF-i3
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_03,2026-12-03_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 impostorscore=0 lowpriorityscore=0
 phishscore=0 clxscore=1015 adultscore=0 bulkscore=0 spamscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2611040001
 definitions=main-2612030053

On 10/29/26 10:01 AM, Shivendra Pratap wrote:
> Add PSCI SYSTEM_RESET2 reboot-modes for qcs615-ride, for use by the
> psci-reboot-mode driver.
> 
> The following modes are defined:
> - bootloader: reboot into fastboot mode for fastboot flashing.
> - edl: reboot into emergency download mode for image loading via the
>   Firehose protocol.
> 
>   Support for these modes is firmware dependent.
> 
> Reviewed-by: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
> Signed-off-by: Song Xue <quic_songxue@quicinc.com>
> Signed-off-by: Shivendra Pratap <shivendra.pratap@oss.qualcomm.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
