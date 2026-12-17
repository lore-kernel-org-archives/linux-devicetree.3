Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797517171;
	b=XrGh1Wx4iRPrV3X1YZG3GgVu84jbfnr/uKMnhglLr3s13xWoIJ4SUHYEYKVcO6bAgylT
	 8e8I7ErKjW5WCPGvZP32FCrfCRQX6MC96eTWN4N/6HiVFx++kXckfcgyqw+pR5XIBG5Iq
	 EEFTl11roDoZGOja601SwiawDccJt29omdi3pdRpt38ILwXV2f3boiKXWCKRh4nXRIww7
	 oUgNtQWi7jITbRrw+IaeLDxk6h/o54gi6ZIFBJFuWb5rilidGVu/rBjb74AefwZFqqCHG
	 i+3qalfHt274jMRWRVW52eVarViTRwf7QjH2IY3RBlDGNQbC6063AqVGYEK+W6CoRBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797517171;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
	b=XEayVTi3YqxwdDvEQxZ22kna2cJn9rOHneVzGmfTCaVqT1w4CbUdSFT+DceutrPGRlkE
	 2WzkiA3kxb4tk8YALzAHWH11DsviGtfC7ve4Os4iqlmOnCNqwe4/cZYGQkKnOD0cVgehw
	 NStkTD80KrdXxs046s0h20olaRqZA5BpWZSi3DNaLYsais3eOb2zKlUYgQ2TP2W5j5ixH
	 k5VRmpkOSL5UFRhLmSGLASzBjxBdcDC0lG99fQZzyb5IAJI72Hca+oLb97mm5FZPgpvcT
	 jicOWQ0eqb5WX/AGdvK0yTLpvLC87t2RAKuohvwHuxFnFTJ/ngV4FsftbgGAa71Vbpw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHgRIvt2;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtXKJ70a;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CBDE3606A32F
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:19:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CBDE3606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=YHgRIvt2;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=XtXKJ70a
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BHBQbDl4090604
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=pYHnj6hGsf9lXZV8V0BNtHzI
	y8aupUIIZ51LLHRrETo=; b=YHgRIvt2jvLjJnrYRdtWmCUeegBBu96tldqYKI8n
	COUyFQ45oeYAJ3xR9bgi7bsSEPXEIXlO7N31r8cCcl8i3NcBuzRvAKVITm0/dTUn
	kMaIqz4yV406JopIIFTF9H1WrSZxL3QfmQXGXwN1fUQVc45MMle8cztkppTz8WIr
	H3vIzZwraGr9S3bZzOzJ8eerJGmyDQMxMhMWJ6oUwwjIJNI8Az9COi+wz/qE6Tsx
	NEqkuOxrodQXcDGdENKZA0tggVgxWu7gPBTU3olXl6QyFmE6kLZXkoULIby9YxD+
	sbBbu8DA7TradFZB8Y0Po+U2e3Sj30UC0+1E/ewqhaQN5A==
Received: from mail-vk1-f200.google.com (mail-vk1-f200.google.com [209.85.221.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jmdce91ja-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 14:19:29 +0000 (GMT)
Received: by mail-vk1-f200.google.com with SMTP id 71dfb90a1353d-5f0245a9009so593361e0c.1
        for <devicetree@vger.kernel.org>; Thu, 17 Dec 2026 06:19:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797517169; x=1798121969; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=XtXKJ70aFFdaHuzQ0vpUghsrvF7meN/hC4FQf63lYgqsEN+kBnaqGWQCPeyPBj4TZK
         YA8r9WQeKRTNWDIQ05OOEqsA+a87KfeSW/qptu5LUu2PYGF8O704BTDxCphjJZOvWfQ5
         sR2FhfkW/FDZwQm17qynWnlQ10vK+EBg6HbKNevWgFSSKeU2UdSMVQcJ0C9w3Yh17QeE
         rQnpNIdpt5vJahPZZdaBaImlE/ovskQRIiN+M+aiw5j0gzwOY4RVAJZ8fw/u/T2B1UlN
         9FSPPqiDBqL3fZAJLTllQ0a1PjFqEDnW7sb29iY95pUhCEq/qF3HwAQt9MRev3s2Vqvi
         ziZA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797517169; x=1798121969;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pYHnj6hGsf9lXZV8V0BNtHzIy8aupUIIZ51LLHRrETo=;
        b=D93/mO2vGHAbjyNnLl4mAhjjad3wkFJqNtlucyDiEMMSZEBejaPrBJHEXuGOY9UlVJ
         CoWxPn1dNQVA12KGhIirp1T2QYHo7MT49VxnFJbo85ZAlj2WPFBuuCMczf3kkCjKFr6u
         dL3rpLEblV/eK2jq4Ks9BWMGpIKizCmvDZHFi5sR8KkLQbusIhHquMK8uwTPFjDmfT7j
         kuSeM4mIOljpFBnBJ0eXSNzQY1LkTLH2x8me5T781ZG2a/aCL+LZKK8kcmq6ud0u5nDM
         AaqgJudB1a1VaFoHIEzlAP2JxSypysuTO8NAyp+T7h9R+qpimDR/gBUV4MJvzBuyeQRO
         5bKA==
X-Forwarded-Encrypted: i=1; AL+hErHS8tLz1aSaf/KKW16uV9CrcQcS8tJ21i/y7/VssSydN54zB59qqrnWojkE5B7482hzgcLmC4xa+E35@vger.kernel.org
X-Gm-Message-State: AB4q+uGalU8u3Z9su0q7h/kKWu6xNwWZ4VVZlg3hD2lqpxUE8fZxV0Dq
	m1yO2sDTqGqNMb+lyDhURqfEdGcoej6RMIKvZbXnnUuZEop8P0Hu96Uqqe1WtFjM2kx5GXp/sDa
	dghUJv/Oyye5IzrpR6LPWbmYsesUevmWeeH5e9LnnEUNfu3Fl4xk4gH1jGsObxd8k
X-Gm-Gg: AZFdTZe+E+N4z1NDc2pRvz6lzb1MKjXbDjGCwKMbQeE3mdFnozIGkzMsyHh9rexej7g
	X610H2K+d2gfg9TAA2uTujUSp2LvB8mhUNhlY+679hV07ITdusLTVMO1xtynS7v66/2EKmttzo6
	K5QetWMPfXrlHPF41dfzij9a77BNdZU9+SWUJbFmfEjCcxDJam/YQMdYOwVcEeIwuSQtguGbaLA
	ojN3l2cFb6choYHl5yhOUVeZxgKWNOU4eBZKmmGjkfhYYbNethYcLzNmMxXs+nhqD+PaWzgkXdf
	qbri5aEbevp8nSKEmXbehlsQycDFdxy5ElJLSEbMe7mtO8ef91oF8hruPLJcbu8fyM6dYZ70yFv
	XW+9vx8IpRr4Y+uFX6eK/tfTfuSnU8LhO7pEmrOFHHnvrDU6j2DPlnlQUqrEVGRUw+O1Hk5Vo63
	0+
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700463e0c.8.1797517168647;
        Thu, 17 Dec 2026 06:19:28 -0800 (PST)
X-Received: by 2002:a05:6122:ec6:b0:5f0:145a:1b5d with SMTP id 71dfb90a1353d-5f1bfb7ff9cmr700368e0c.8.1797517167959;
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Received: from oss.qualcomm.com ([188.27.161.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ebec508575sm5106540f8f.5.2026.12.17.06.19.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 06:19:27 -0800 (PST)
Date: Thu, 17 Dec 2026 16:19:26 +0200
From: Abel Vesa <abel.vesa@oss.qualcomm.com>
To: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Christian Marangi <ansuelsmth@gmail.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, devicetree@vger.kernel.org
Subject: Re: [PATCH v2 09/14] phy: qcom-ipq806x-usb: parse the tx-deamp-3_5db
 property as documented
Message-ID: <ducick5xnecf3mqe26pb4po7smvqzli6br6dp725etviktdwwq@7tty3b4425k2>
References: <20261215-msm8974-usb3-v2-0-355309fd8af2@oss.qualcomm.com>
 <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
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
In-Reply-To: <20261215-msm8974-usb3-v2-9-355309fd8af2@oss.qualcomm.com>
X-Authority-Analysis: v=2.4 cv=NrhE4MdJ c=1 sm=1 tr=0 ts=6b23ef71 cx=c_pps
 a=wuOIiItHwq1biOnFUQQHKA==:117 a=bAt6GvX9gEzK4Qdt/lkjMw==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=EUspDBNiAAAA:8 a=NmraHmMJ8yLpe5Xe7oQA:9 a=CjuIK1q_8ugA:10
 a=XD7yVLdPMpWraOa8Un9W:22
X-Proofpoint-ORIG-GUID: 8qbIe9Yf86UGGgMygPVsLAnHVvza1aUy
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfXy7m4ii9ae/HY
 RGzI7wYV8N5aADGdGhsrr9N+33sa1lfEZMZ6pi/giH5cS9fHjKadmAe3OgyVkvKxGOP59b3PFxT
 Sv6Z8B+Ui9hwoEvv0vRLCZ3FHd6vm5Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE3MDA1NiBTYWx0ZWRfX5UaT9aBSNgm2
 K42C+I+ueisYB69EzoluCsZfewiYH0UiSSE0+SjvdV0rpiSQn0y/RYHMwJXe4oHPxrJZ8PoC+Dx
 nyPpH8ezRH8s7WuZOgHVFHL6cWp8qotRGA5iAl/GiDEOqSOUtLp09SOu22/53fF/+iAiqUEii5z
 TJfoP/C3uX2GMoZEUHfejNFbn3QsGEg6Nh4nYeq9gTKJxfhF4FZl/cKcTdp2RGu/bG9mvWcXi/2
 HJoJBZPoTSACDKXNcxisTcBe7U6iJNuSUaMMcUU+PbZEhX/D8qzSfLYS0nxyutQcO1Opl2M3Y2J
 /jSC/07HrjFir8uhhU8E5RkLDPGcS+4dufngnyYtUODi8av5qrwkVmlPvDHx2ERqfL1KQQFRGni
 ZLEzbqkCTg/9AhHn7d1g208QNlQcLzLZ+9rgz81l0ceTKlFeAnnYJ/gQXB5pK1nzkIaXybVGKhK
 ll+9b4ActvFcUHMJJzQ==
X-Proofpoint-GUID: 8qbIe9Yf86UGGgMygPVsLAnHVvza1aUy
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-17_04,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 malwarescore=0 impostorscore=0 suspectscore=0
 lowpriorityscore=0 bulkscore=0 adultscore=0 clxscore=1015 phishscore=0
 spamscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612170056

On 26-12-15 19:14:47, Dmitry Baryshkov wrote:
> The driver reads the transmit de-emphasis override from
> qcom,tx-deamp_3_5db while the binding documents qcom,tx-deamp-3_5db,
> so a device tree following the binding is silently ignored and the
> default is used instead.
> 
> Parse the property under its documented name, falling back to the
> undocumented spelling, which existing IPQ8064 device trees use.
> 
> Fixes: ef19b117b834 ("phy: qualcomm: add qcom ipq806x dwc usb phy driver")
> Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>

It was hard to spot the "_" vs "-" even in the commit message.

Reviewed-by: Abel Vesa <abel.vesa@oss.qualcomm.com>
