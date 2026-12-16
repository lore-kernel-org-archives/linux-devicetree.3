Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797420451;
	b=OhYmVyHZQf5PjBo3ZV0mhuiqFZdPSv1hrYPjpchiOrQmF/IgxL3fl4IFj75Ctr7okQ+n
	 saUhnctpZYls8P+kyZBE8iWvuPnlQMAS+eAv5iNG6SXV9SUJ1iaz/NuWyCJ69RanhPVLx
	 NQgSavZaS6YVvQTA+d/4FaL1doei6RpxK8JtBH7khUwoo6mUkaRZYmg32kwcgsLzndK+a
	 efCSBg2jPyYMhW46wOCdw69QYXNGwgFNPz49hvL6KdioYmFtp6DhdLdHUSR4hqO9SxWR4
	 PwDEJKlLb0KWItD7zB9cNIusZgm+VGl7SgLQ5pgp7UN0s6JpQQ50zBhYbngg6hA9Hbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797420451;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
	b=ZXmDZyqT31Q6JCUuIF+2uZ2TJVxodjdHcBc++GFrk5ueUXpiX76sa/GJUPxJkSlhL4+5
	 a/4qiJb/ix1XEVRcDwRL4SelfVDoYJgdoytqtQpnD5ihyPyLJB8tvUHHdXQuKb+oKaixY
	 BrYM1SnvVhy6SAsxkIOqy/9DhxDpJvMYLwHR9ByL+j1Vp9ejYIOJhBEpTBPZJ+F+H+Phl
	 VVaQv4TI+AslVH+SzQAf4Ng48mY1MFuxqgm+HyWDPqvpOElvLz3NqgKIv0F/OzMvcgb/z
	 uS1dMuEXkzVVL0PD7k+5vgsCGaiE6oOhy8/nKFB7JcEOJTI0bBcmAAA56uEqBiTH5sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="UWgg/17h";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 879B7606A326
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:27:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 879B7606A326
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b4S5F3UI;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UWgg/17h
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BG8BOxP425349
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=; b=b4S5F3UICSnmi9Hg
	hRGtG4N8zJz8mDLkGlJgTgZYh9w5zzepzIGcvm4Ve9k+QLSk9bKBPS1fHfrluObo
	CbDK7LjoBP2ru2XwZPeEu8G9WzzVG5DQgTX4cGyIxO7URhszUyMcA8n1UmBBxoKX
	T7f3RJGYefRVPAHDjCKwYVZChXaO6hr12ZIGsFPH/0eRelDnPHScY8V/T7ihZ1qW
	BocEQmwN5LGha5EEOd1b+CRy9C5bFSAKJQpRyzeGvKbRMURPi/IqJrQCKRKKunMj
	mMIsjEpp8mybMeeDb028OuXyxN2B/LqvLYJ++rFGjCqeTI4q+TJrMx5ru79t1mVy
	8Gk7Tg==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jkmw1sjeg-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 11:27:29 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55ece5baa1eso2548581cf.1
        for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 03:27:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797420449; x=1798025249; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=UWgg/17hu1KcTA/XyTYwx3J/RgKh9MScXUdmpl6Zvjcsy9bc7pxZsrrVMi3a3EHQ0l
         5X3yGBPg034D7T7M1bna0YkLKEtH46u+ISR1u5AAjfdDgYsPgE60duG0GUOG13WRNcAS
         RrB3vUQo2O6SNdk25sR7WLmznjYaXbOm/0SRo8IbO/eUMg4HWQjFLoCRj6vv9SJy7yOr
         7NHz2OvDGz2nGajSiDO7vNV5Kc2rp49HHh9SkB7xRR+9EDkMlro323JEQ8Yj2OqFlv5K
         RkqaAN31ZkaYeIyzepYzL9RmCpjwKZpeNjSNWh2E/cr1OhlT4zt4armyNyy2WZ7i2X5P
         U0LQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797420449; x=1798025249;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VOMtFNkGDqFKkFeNdTpeZ+LU2uDUeZwdTIVI8/ILkTU=;
        b=jYfhVRRiTp+sBld74xZPU1g2fRNdkjZ9dbpYoCGc8NJUNoNbfFoyw9QFI2siUDYDBg
         hVdaJWQQG0vgyEwAGH4LnErFGnZlRQ+stVdjrFiIc1nPb+3rxlVi4BRNVtlLn/1SNGOl
         l4k31jvTQ/BPVdj8gpYr724ETBfxvnx7EXJ/p5W89Ou91EmsTuswAjDiNgrd/kULFrI/
         3ricKRFspuPF4dYi5BMjtA0zDywSXh3W/LU4NtWAyvrKdM4JY6wW9Xnx3vR1btgbl/+/
         UErNzv6Lbldj5Fzugj2hzzdmNj+/KGeF9txynZxjYqp6WtOC/wNiMOgpjMBHtwEn7ZU9
         bm5w==
X-Forwarded-Encrypted: i=1; AL+hErGTQIOTDEyNPfdNdAlN/hezlt1wL3DoZq7Ik5DXOj0XhjFqb72O4GV4igOzsIB/7MueNKLVkkdADbH1@vger.kernel.org
X-Gm-Message-State: AB4q+uG9e/t7Y8bCI2B43IwP62niOiYJjyCU6LDrK5toyAZQBbdevOec
	VCk7g5RBAsUIqsHjwt7PNZrV5eIshy6OdhQmY9FC5Jj1Lgt0nZQ3xCzDi4j7+C7rvktpoJ0RyBe
	E4Z9tgDYwIQtb2ODFIuVwC2hLbGNIdntOHkNKCAV/eAdkHx/4Ar/iYcJdt5Ai0xGH47rxFkO7
X-Gm-Gg: AZFdTZd2a3O6HT+ErQlvbzUtU05PfMKFgjwXB9iEvyQkztI/lYqA+OVNf9Yp+9Rt+FZ
	JOMlaZ7IZI52bzunoaBJdca2/0yQk1jQeUaBYsBvEe/5u5LYaLK/ZxE58vQRTiq8hyfvzbcqHfz
	rKcMI0M99frWpv+5RDayyxWCutWSTA41gueklEfYoCbHuYUTcE3VY6RcH2n7VLM/Gzt/ld4aN+c
	9aO34GCRRuE65C47RjLkmLrYVK46gevBRliWsuOaqJ3nmu3WvIvsMsRW7niUVU9/A1Nv5a1bb2G
	jYLhTc9WBjKcknHHnr+hUgnKkj8tXHTjYsPCYOwDp5AlnE2d0VJuMpUqsyD46f0lCKeT387Zy62
	HXKyVKFWqFsu+z9jS3Ma/WuLtV3YLqtJcpEqvYldSbmzNPZArdopjG4kToqONRtC9NfR31ANyuX
	WJvuD46w==
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648901cf.0.1797420448551;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
X-Received: by 2002:a05:622a:8595:b0:538:40e2:ba55 with SMTP id d75a77b69052e-5603dae6231mr44648501cf.0.1797420448043;
        Wed, 16 Dec 2026 03:27:28 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670ece8acsm69791866b.49.2026.12.16.03.27.26
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 16 Dec 2026 03:27:27 -0800 (PST)
Message-ID: <558d9c02-cf61-466a-be4a-604fe1d5b341@oss.qualcomm.com>
Date: Wed, 16 Dec 2026 12:27:24 +0100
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
Subject: Re: [PATCH v2 7/7] arm64: dts: qcom: ideacentre-mini: Fix the usb_mp
 port 1 repeater address
To: jens.glathe@oldschoolsolutions.biz,
        Bjorn Andersson
 <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Abel Vesa <abelvesa@kernel.org>
Cc: linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, Mostafa Saleh <smostafa@google.com>
References: <20261216-x1-ideacentre-mini-prettify-v2-0-83980f537640@oldschoolsolutions.biz>
 <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261216-x1-ideacentre-mini-prettify-v2-7-83980f537640@oldschoolsolutions.biz>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX58JDt6J94H6/
 HemcW0cOOe/q8q+2q6/XZBkEQmciNFX1E4LAoLOinAZDw//jvAkQXkD6SAAhy/AFp4Gt1nlvmNI
 P02fsbpKZxjGh9gPVFnRFRnop96mOrtKeuCv9Rcqv4My1fKmhp4ZBkh7lQCqwbPlkLb4rspjvNk
 xu5hLBccEwDkApkqJmgHtvYEdz8HRvwez3DmqCgvrGc3pM6uRsfiLWQiglkiLcwvIM50EaYElQ1
 YPRoSc1kQRULH+wnzry8lEl7m1gQym+igKJY0+74femn9teCLrpRnHZxmc4ELZxuJu/12x31oc0
 FFf6Yi99Nj2zz+yfMKYF50xqTDFA8d0SCBHRRCQyuNXybWqOXmuPCFfu3UclLVMTC2qpdmVihc7
 WUojoZnUVHuokLFSay+x7tkXVXL41bgfaCwMGPnXEQMO4aO6wEensJwGG/O+16Z4/krVT2tzv3B
 Hho1Giwh8MgvPBcnAsg==
X-Proofpoint-ORIG-GUID: xv4aaSXEBzocAjoUbiQaBHx8thYx4YXQ
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE2MDA0NSBTYWx0ZWRfX4kWmFTU++JH8
 qbYFX4u76BUHflQ6e2sVvhx7RFeJ3+aTEV5hG/7IBhLZ5Trkqc873RmHLH3XwWFfkJuJF2gJt04
 C9blunUCE2uppRvwcKHsW/e0rYToY78=
X-Proofpoint-GUID: xv4aaSXEBzocAjoUbiQaBHx8thYx4YXQ
X-Authority-Analysis: v=2.4 cv=LpcHWXdc c=1 sm=1 tr=0 ts=6b2275a1 cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=gxl3bz0cAAAA:8 a=rf8Uun5YVxYcdOyL4ZYA:9 a=QEXdDO2ut3YA:10
 a=kacYvNCVWA4VmyqE58fU:22 a=kiRiLd-pWN9FGgpmzFdl:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-16_02,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 lowpriorityscore=0 clxscore=1015 malwarescore=0
 phishscore=0 impostorscore=0 adultscore=0 spamscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612160045

On 12/16/26 12:23 PM, Jens Glathe via B4 Relay wrote:
> From: Jens Glathe <jens.glathe@oldschoolsolutions.biz>
> 
> The PTN3222 eUSB2 repeater for usb_mp port 1 is at 0x4b on i2c5, not at
> 0x4f as the DT says. i2cdetect on the Purwa IdeaCentre Mini shows a
> PTN3222 at 0x4b and nothing at 0x4f (Linux i2c bus 1):
> 
>      0  1  2  3  4  5  6  7  8  9  a  b  c  d  e  f
> 40: -- -- -- -- -- -- -- UU -- -- -- 4b -- -- -- --
> 
> i2cdump of 0x47 (the other PTN3222, bound) and 0x4b is identical except
> for four registers, so 0x4b is a PTN3222 too.
> 
> Fix the address and the node name. Label, reset GPIO, pinctrl and the
> phys reference from usb_mp_hsphy1 stay as they were.
> 
> Tested on the Purwa IdeaCentre Mini 01Q8X10, Purwa (X1-26-100): the
> repeater binds (UU at 0x4b), and a USB stick on usb_mp port 1 enumerates
> and survives suspend/resume.

Did someone test this on the Hamoa one?

Konrad
