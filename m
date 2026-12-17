Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797502332;
	b=zDwzLjhEkVMUImB4/x9QXh42UqLDygMj3KVjFKqisZVek9ahOng7sIsCb8TswDOAg8Zs
	 wkHGChjpSPqJbpEn7HN9TCoGK9xRJxwKmSnLPVXnL8dI0SLL09LxuqduiTrtLR/P6NsbF
	 LCZe8m/Umc+XETsDESEmsEj4vs2rraslgU57vzkjRI44R+J35muNcV8Gu6oD3GIIsDOSP
	 tZhHy+P1gDPmp7+mO2WFJeC5UXlvTQ0HPAACKgEs2ML1TJ8IZtYiYwvuUKwHoUVX0JBZz
	 Ylw83Vavn1+KRafObhL+RXAnMbMuC++KIQ9Dh85T2MQwzu48zIALJdKG4xHPoD1gRHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797502332;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
	b=cYVLtpurep0NcWkC+1vFPZjIyJ3A0HolUS8utyXPkBNQYLp4VpQeS6vQi37WrhJKCal5
	 e2PTTTKYNek4MpNSeVnKJpefaMfgJlN9y9yLZGQABf+jrxhQOJw0yA67jFmfJsO2Rbm15
	 1PHsL2q/mucyq8mxNPe5eTgyP5rwqeGiAZCpxvUHhhYA0hTcNRJpexkJkpGBcJ1mQuobS
	 dfXQr6h/cFJTGAP9P4tMtI6+vGdla/pWmwoQ7Zciy+iUPCOVzRWXfHkpyZF/NblnEdnQT
	 UIvae3BXgQn2ihKBd0aqTel+iCSArJvrHf0IB0GSbAuN+Jzf4WOd3dPgyCef+gapiLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P+YNHi7d;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrcXeNSm;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A55E606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A55E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=P+YNHi7d;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=VrcXeNSm
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BH7cD5Y2944112
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:10 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=; b=P+YNHi7dol25sL/+
	IJzW7JRrLEPAIsUDkwJROqENX/8o1XRUU7/Oqqu7XRgx1CF9GeeD9/WXtx4ZG0v8
	XbnrrPNfb1pylmmxabym7fIMruOSz2iBtob5104SrSpYxfs8qYtm9dnLxt7t7Rz9
	p8bgDkJJSgFc50N3AyJX7OToqKv0nLJpDrFTnjTDNSLXCmmQ3J2tLZyGzC64Um4R
	8z0JSoRMl7bCnf/TuT0c54RtkhavpHyEzjb4B3oROuunriJj8LocAGSUOz3PPqCQ
	W/eBYAkZmK6GbMzHM9eaP3K7FaU+NnoiADZwOSiEW3UUCZJN2Bc0Bp0RrebI1Jlg
	F1RI5A==
Received: from mail-qt1-f198.google.com (mail-qt1-f198.google.com [209.85.160.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jm7hghk6c-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 10:12:09 +0000 (GMT)
Received: by mail-qt1-f198.google.com with SMTP id d75a77b69052e-55dc507006bso1337151cf.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 02:12:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797502329; x=1798107129; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
        b=VrcXeNSmHnoF/25DrF+9xTX2im5dlo7EbwFpP3ZQzemwcgCKC4HLakcBIRPTxFglPY
         7efJ1gOmQAEIgkXcqUWs3y05XbrN5lZfPwoGKEZ3NmFQiAiYldJG8p3uHgsLqFbVyV6N
         VrFOTm2oY2bvnCg2jjfYXTanDb9WXB4ZY6m53uH8K1KkjdZ/bfRSEGs/3tCO8xU2ZzGb
         r7AxQBwP/AXLBHFHQDM4iQZG2GdWbpldTQlQCLd/67Ntp2woRyGyazPzPvIXgj+6MAJm
         66Ws0hja05fWVCFouvIcCQ9MdP/EJdvpvvKlp9OCz1YfvChCsgvgyY9ab1C45S76jH4J
         JlKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797502329; x=1798107129;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3E+oQ4brfcRVdGjFvofd8zVZCjG6nHQBPTA3Cfa4OmE=;
        b=vuCw2F+Erb2l/YmNqx5fnYY+0ISLoP9BkF76WE6ccpQsLLja6P9s9st+7OAFr4EDu7
         luDdO0LdwUhsAKtBrkNCf2h/5o3B+Wto5cKjv6Cj7MCYNT1F1xSMzMjI3mj/RFu30qxg
         P0TRELQoYgkM7BGvPZBnIQVrAAMJ0LTjEiKQ7gjGM0E53GavXzDlcCyzfJ74/Rc2yrDF
         cHdA0zv7AkEY+mj6B00vw0i3zvp1jtKXfHEafbwyHgb/Se0CT1wDjvESq3jksYQdSwwe
         0SdP43Y0eZZOIOOdQYr4+DmTbuSkGJkmL4fwGbRlqM0YOjl142VijX5JrnIXkIFuBpF4
         QEHw==
X-Forwarded-Encrypted: i=1; AL+hErFgiVy9PHh4rfKS/Ev2QHpMGrnWTnX0oA6sNfN0eKBX0bSsFbRTxQmY5PjICav5tILC0+JVrKgj2t1n@vger.kernel.org
X-Gm-Message-State: AB4q+uF5i7PHmXD/U0ZdFDo/Fc6NouZJ0uVUT9a+yUl62KE1SQL0fCuB
	0KaFhaKfGGrfx2pWUpDNtwsP65/fldt8kn2ZZoHB3ER7qcvVYoiYYfXJuF3PvbbcR6GUCLaM1H2
	IkSj2oXYZnCOOgD8ROMKfW5IuqzwlaqIuMESmqBzpOw5G8efBd91gssG+lan+JXWu
X-Gm-Gg: AZFdTZeMinYz/vudb2be2eWIQJv+cZEzzJ2RZk8NupKbj2YsMAXgGgSAhj42Wz/3jBX
	mrFGqDiKiynNhx0D9G99oSdwRMNhHTeHfFLrtQdK2vhGylpkUc0inlTI+ph0urWFT0hzMGSv7+0
	/Bo6P8tZW8F1r+oku2xctekla1LKZAbWbrSXhr0bUeSAu557mzNczaER/nxNQhLSI2PciYVDu2N
	wsx5Zw9oFvbQ3S8JjttqqrbWEgW+pgizza2/9EFgWKL+Otb4P7ONry3Fb8wgDoNl9gxT507Z1RV
	Pg2qDJcfSponOdZxxRqAv3KX2gycZBC5K3ikf/OdocJ6VH8o9GbY9fU+tYvXxBVmlMk7Q2L8TXS
	YzyWBn3BF4rHRFDnkYRF3a61Em+i3c0ublqGGtBxB3uL8HuRBRwlxuxPnMtOCv3BZsUqrFSvMx/
	zrE8r9Gw==
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr4158691cf.4.1797502328933;
        Thu, 17 Dec 2026 02:12:08 -0800 (PST)
X-Received: by 2002:a05:622a:95b:20b0:560:56cf:4921 with SMTP id d75a77b69052e-56056cf4bbcmr4158401cf.4.1797502328529;
        Thu, 17 Dec 2026 02:12:08 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670f14867sm158162366b.85.2026.12.17.02.12.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 17 Dec 2026 02:12:07 -0800 (PST)
Message-ID: <51815f4b-f5e2-475a-8e8e-78b8585cd7a6@oss.qualcomm.com>
Date: Thu, 17 Dec 2026 11:12:05 +0100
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
Subject: Re: [PATCH v7 2/2] arm64: dts: qcom: Add HP OmniBook X 16-cp1
To: Jeff Roach <jeff.roach0@gmail.com>,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
References: <20261207133341.6866-1-jeff.roach0@gmail.com>
 <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261207133341.6866-3-jeff.roach0@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: PobopHLlIHCoWhSRQuMd6dZ40LwzHL_0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXz8oePszZr9va
 NA/fJeJWmQriSyO9j/6czPgcY8yBPcHzYb4nljF336D0OIYjwgU/VG2doAFRw5HLZSu5O5o+wRZ
 TODSisZQgwvPU9toin9nZIUWF7DGCk0wqr3Lojuywl28PLO52hAkagZ0BAiYxrrB92tmxFkpSK8
 Bck9XdSaJfnd0odYNRAOHiijXizMAiam12E8mZGyRvjF0ZOvxaX+FF+rZh41hm/9MMB69V/JWBv
 wOoRuy9qbUCo6l0tDYpP5BTmjhexk7u2a4Nv9zNsSirxH3vAMA3wVgQNnEFsZMqcewJdwQ3Qgvk
 3ncVEHiDtV65NZ4rKpcSTxZh3BqMsJx/DZoVbZg7XEPSOSarPM4Y4j2vFp7sASUd1Nz8p1pNEvz
 AebOwyIXXArSI3Nxu0IgtZogVtsFadlcojt3nNspdERoX+nR6vNJcW6fcpJArb8f/75k6GHICy8
 v8wNetVyfUuvYjcGYmQ==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA0MCBTYWx0ZWRfXwukmc1Ky5+q7
 97Q8slQh4moG4R44OS8fhegY5m/Y65Ux5N5gzNVpvqSqR1FXjheo5Tq+bbx6dAm4mP902dLD6U+
 MtP+479CpmWaUe0IY8i/vWvi/R8ckLI=
X-Authority-Analysis: v=2.4 cv=LdmpeTfi c=1 sm=1 tr=0 ts=6b23b579 cx=c_pps
 a=mPf7EqFMSY9/WdsSgAYMbA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8 a=EqMYrQhDHu5staY9nacA:9 a=QEXdDO2ut3YA:10
 a=dawVfQjAaf238kedN5IG:22
X-Proofpoint-ORIG-GUID: PobopHLlIHCoWhSRQuMd6dZ40LwzHL_0
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 clxscore=1015 phishscore=0
 spamscore=0 bulkscore=0 malwarescore=0 suspectscore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612170040

On 12/7/26 2:33 PM, Jeff Roach wrote:
> Add a device tree for the HP OmniBook X 16-cp1 laptop, based on the
> Qualcomm Mahua (Snapdragon X2 Elite, 12 cores) SoC.
> 
> Supported and tested:
> - Keyboard, touchpad and touchscreen over I2C HID
> - Lid switch
> - NVMe SSD (PCIe 5)
> - Qualcomm QCC2072 Wi-Fi (PCIe 4, M.2 key E slot)
> - Two USB-C ports with orientation switching, USB PD and battery
>   reporting through pmic-glink
> - USB-A port (usb_2)
> - Webcam on the internal USB 2.0 host
> - eDP OLED panel with DP AUX backlight
> - DisplayPort alt mode on both USB-C ports
> - ADSP and CDSP remoteprocs
> - Two speakers (WSA8845) and two digital microphones
> 
> This device tree was written with the help of an AI coding assistant
> (Claude), starting from glymur-hp-elitebook-x-g2q.dts and the laptop's
> ACPI tables. I reviewed it and tested every feature listed above on the
> laptop.
> 
> Signed-off-by: Jeff Roach <jeff.roach0@gmail.com>
> ---

Reviewed-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

Konrad
