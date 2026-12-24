Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798121405;
	b=rSZ3rAfK1+anu4KzkZYNwN+XwFtKkLwjqUo8eQ60SLqybkN9SnIKFz1ro39SvrIPgDoQ
	 +owLe7ti0lI9mPq2humALRwQ//OJiJ99hXCR63qhqZE9Ai4A5At7oaGQLBqxmbaT9LCX9
	 vmy4APkw6M93uuQizT6y5FvDm5T3Ntvp/0IRqulnL95Yl0rwKAAxRkOxLgnsNt1tRj26Z
	 Qkmvq5NM0ly78lZHBXzkjTuUS0VeWXdFmAbAWCxy+ueO19ycahyAlUNt8PSoEYCO/py6U
	 7092D2vJNJJgXdCg3tK33WkcfaJZFMmYNIo3uLYPnv3A69RLceTIhuvzAGyU2IHsSIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798121405;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
	b=m4hAIS4nM0Q+dSt6TDoUyFCwiBHhzpIeMpKVGVtKXeP6mkCdS/6sO2QhKr3PQyEDJv12
	 5O4Wjj9kE6spq7/ly9ZtS6CQOnna8XlJhfA1kCpOKiBcboHelSGZ83H8XK4U51Wh+bRK2
	 Qmu8zC/Qo2ubmRoodvPIWmkJjUnWqiV6zWUEaXdR4RaxJXRQiBogu1ajMGGnMgRNWKnmf
	 gcmoHK8dFWakUjBtZX7JxUPlpcOo0ZZ08aV/m6kFgz3v3u8qH7wQzUY52wvnD0ntO9o7t
	 7PhSNvDZnkHSCoDfpDbUhz0q6DstjIsIvkkxPOZTi7UG8pU2i+m4Z2jJPfouEkCu1+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh7B0Xlu;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xiva3MHv;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8306606A320
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:10:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8306606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Kh7B0Xlu;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Xiva3MHv
Received: from pps.filterd (m0279867.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BOD3Jss474317
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:10:04 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=X7HGCx9dGQnQgitR6cK21ocl
	XVryatf39rPtj1wTjqs=; b=Kh7B0XluQGwDG5/pODfYnMwRG9hTnr7dpkp5UT1v
	ODs+JArzAp8/Uu5nHHMsKvUo+ACkpWRQoQgdHAwW2JXXU5HgoVPAmJPGHV1mxz2R
	vrS3mYl0zLb5WW9djkGQ54Q1/bQ6ilyTIbchEOjh6Kzh44OdtJpxi7Nnkcbx9+UU
	V4ra8P09wv1n9DFhdcOh7x5Dw2iOValPGWMZjVzzpagRn/NmkQnGlHXSaKkaEfx6
	2lWQ09opHvTRQsvrO+Kxj2F7UiiQOrENvLJrWu7xOBw1hlcNczG1YNT+7LDESPZz
	OW8FcNHIZRZyc0+zeMSqdGxRsk2D1MmuKx/YoHuFIyf8VQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4js1rnghrp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 14:10:03 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9523d235933so383281585a.2
        for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 06:10:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798121403; x=1798726203; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
        b=Xiva3MHvxOOmwvOBNy3OUlpYjChDPBqvkH7mVD+ICUy2LgsW6cygxqspHonWWwFK0Z
         meInflXpHDkhMoo4LYHS3SSl3dt2yA7xN1KHf3PI3zhNEhVLLwLWVcE8+K1QHDe5hwTm
         ylLNqgQ9EEzlISPd0KFva300gYeISxZlc5KHPN8HNjuxKVDa44s+vkDluppnXPaaN9aj
         wChb4zUyXBKLx8NI8p/WAU238yyrx01S2Gy+864N6qE6ah1Ur4UpQ0rlZAZ+f3lajhX4
         fs2f8trsnJoiUzuWQTWLTIerGulXb+wa+7lgsDZr1UurByrRuDkjYxABQq+FN1pW1uxI
         fBkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798121403; x=1798726203;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=X7HGCx9dGQnQgitR6cK21oclXVryatf39rPtj1wTjqs=;
        b=kFm2NtX7i0uM+iyQgCbM3BPnIvKq0eYuv/LM3fUfb6Wdjza3i8SM5JgRoURnMQ1Ms8
         z6wUIuqMe3PiFE23VkaePVgNmZAPjGCTHmhBYiTk/nbkbtS9LJhZqplHD/f38z03vdoj
         STysBF26CilqOxl+JNdYvKkUghkgrQ9jBACUbwNHa8DtgGiq5XAb5wqYfoFDctMKeHFI
         Z1gA7aZK8taUu/Q1hEtC6p7bXdv+VlsEqKsefxmxvX2M2saB/+8sQzJs280QNuVmSn9z
         mBBKE7AC1KUrPTLzBBdHec7UdVTM6j1b6+w60KAMgKxG8PfkLWZen+wHgxHQMesTQNhs
         ldEA==
X-Forwarded-Encrypted: i=1; AL+hErFrX3UIMEh9OcdDluo2f71w6e+Tpj6lTRRbjL4lomKzxjlu1SRWF7y3mBIw7FpZwKh3yapJ+Aif9hCS@vger.kernel.org
X-Gm-Message-State: AB4q+uHS3RuI3pm3RA+SPYmS6o6//JWY06bsdNAHUhjRXL7NbZcCO3n0
	+UDhG71LmTj1kEDE8VhdeGEyBFU+NyqDgd8lL07EdB0cvF2Oxb18m+X868AAMYKBkyNzT6BDG1V
	rEWTPnOQJuKSQRPFtjzXYy2A+MFj6xo8+CvmYgiXwtP+Rxz9wC2vHhy4WDJcyQDm8
X-Gm-Gg: AZFdTZcf+aE+AkV4bnoiKY7PiZRmPbrC9eeRZafnF1ru2XxdE1JAr0xnzpZM1NqfDtq
	pwYZchCl8V/XvgV8uBM5f3MyUyFhdwshgb4S+Fs4QcCEY5HqGRuQ+Be6lH4yqKY92CvdfSkfr0S
	LDGQ3RqYzw6h9ElWszQadZGD0Mv+8LrD4tCA/iS+9eCbl7sl5QsuqJqV+HGuyq+UcCHFq7FIUss
	dIEdaphKTlyRx7/isuvv+Na+sqy6AG+lsrkgZr5UqMzHoUjuM7FcU7RgIUR8i3gstdzNlrpGw9F
	PRiQ4E3hLgq4NUofYXYmzEWCydJnmc6leqfjloJ1alIpb3m5+p1ttW5/+1re6hJY5maTYoGml/u
	dGGPi+X5whvxN5ydTxACbc1PXVirBaYkpJRUehOTti3rOugA+hBShlTLIHnGKYS1DM55ZdxmJeP
	s=
X-Received: by 2002:a05:620a:410f:b0:955:312e:69d0 with SMTP id af79cd13be357-9562ec8df5fmr1616028185a.80.1798121402526;
        Thu, 24 Dec 2026 06:10:02 -0800 (PST)
X-Received: by 2002:a05:620a:410f:b0:955:312e:69d0 with SMTP id af79cd13be357-9562ec8df5fmr1616018385a.80.1798121401801;
        Thu, 24 Dec 2026 06:10:01 -0800 (PST)
Received: from oss.qualcomm.com ([86.121.162.247])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4f0bcc1ee7bsm17648507f8f.8.2026.12.24.06.10.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 06:10:01 -0800 (PST)
Date: Thu, 24 Dec 2026 16:09:59 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Xueyao An <xueyao.an@oss.qualcomm.com>
Cc: andersson@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org,
        konradybcio@kernel.org, robh@kernel.org, linux-arm-msm@vger.kernel.org,
        devicetree@vger.kernel.org, abelvesa@kernel.org
Subject: Re: [PATCH] arm64: dts: qcom: eliza-cqs-som: Add firmware-name to
 QUPv3 nodes
Message-ID: <cfhwop33ur7igkejuvd7hhs6uwjk3v43yainhy2u2b5sfhtbkb@5z6gfcgbqcec>
References: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218-linux-next-v1-1-1dd685dfdd12@oss.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfX2x+zN6rv75J1
 lCG9SgV4qcQB4N1BlMWkAKaq9NMOGqLky0sAw4L4kmty1OfPEgvwSZ64PU7ymmsggycv/PRYoLd
 Xo2jXgk/jgFjSYsw5NkVTbfHyilWqZ6F5rNjWdZm0ha/B0umutz8ijN+5Wst0ONHhhA1AdbTLwj
 d6mVh4zoySyeHRR9drc3xrJspgPMFpiKhhHCcI7leiSsqsfdHrbS/ZUgdXsmIY5jc2K6DEOQk5p
 kl4tgLKZXbI+RLGxh4o8jvN5oZHnDeY5OPhEymAYzSgAyt2iDLWMKoPo0P6waRmlYx8HNe+YiKY
 8/5yQB3lKJElJr1HQZ/0JXN7OSrsQaUZiDC8OIg1iCo8J84PU7y6bjM/LBqTZS0ymDsDXKH7kbZ
 qz91dBtwU4CnGNWK6AVRKLjfRxuBjeU0o1ryrNE0l5dS+HfK3bhJeBmBuavlwxLQIeb+bhgwXwa
 g/pr/vp1mEYKKCOk7ig==
X-Proofpoint-GUID: cIz26NYcdgl6cq2Rj7jQo3LJTtpgvZxo
X-Proofpoint-ORIG-GUID: cIz26NYcdgl6cq2Rj7jQo3LJTtpgvZxo
X-Authority-Analysis: v=2.4 cv=FPiOVOos c=1 sm=1 tr=0 ts=6b2d27bb cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=ZFNCnz8jk7iTrHZo+Seg/g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=eoimf2acIAo5FJnRuUoq:22
 a=EUspDBNiAAAA:8 a=B4HikTB3W-0rk1GVoTwA:9 a=CjuIK1q_8ugA:10 a=zZCYzV9kfG8A:10
 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDA1NiBTYWx0ZWRfXzlLyNXEbD71R
 NDwyBzJPaOwBrmtJ6mxOx+izNnPg4AJwuR0x540oqsubU52+d70zqOYRBm/dzbeD9CaNscDOx4B
 jsiP6PNl+VwiQAUNsLgIISGoY9beYJw=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_04,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 clxscore=1015 priorityscore=1501 adultscore=0
 lowpriorityscore=0 phishscore=0 suspectscore=0 impostorscore=0 spamscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612240056

On 26-12-18 17:25:22, Xueyao An wrote:
> Traditionally, firmware loading for Serial Engines (SE) in the QUP hardware
> of Qualcomm SoCs has been managed by TrustZone (TZ). While this approach
> ensures secure SE assignment and access control, it limits flexibility for
> developers who need to enable various protocols on different SEs.
> 
> Add the firmware-name property to QUPv3 nodes in the device tree to enable
> firmware loading from the Linux environment. Handle SE assignments and
> access control permissions directly within Linux, removing the dependency
> on TrustZone.
> 
> Signed-off-by: Xueyao An <xueyao.an@oss.qualcomm.com>

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
