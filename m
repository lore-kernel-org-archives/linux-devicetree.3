Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842163;
	b=sG2YVMpncgwgT9EiQjfOqDimGHoIO9Oj3P8Cjpy1WRc3j3Z3RFnCELvOgn+Ke3u0nux+
	 rU4wTw71i+Z7yb7uQ4uqsmfIjWC4PS4Ncga/+Z8FBpufE6FdpFT/NVOOBCJ4otVOdaAXn
	 7CtRpyzdAlHoZ2KeOhzqGwEnZsIZASUAF4edimO/3Bx+6eRk/4KCDd48SFW5AQWbkmQx5
	 mPuCYy9dNuu1iOAwQz0gLRkkViFmiXmaDRH3FGOT2+F194Wf7TW+5L72s4Rk0Lynb79Sz
	 tv1CYIEQByNXhJXBzybhxQ0GPpQBN7naLQ5JZVmHcBBCzS642VSrvgQz/Iw5qweFxkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842163;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
	b=JjaeRb1bXGHKacq/SnPL7siUSSaAtwLvr4l0zTxbD+JBMuPEOXS23GSne15s6rQQNfBB
	 /HO30mw3SC1QOYHXQaTauO49XZvszexwkEd1vI1aQxYtrtbIAj+yaHfgKbwV+La5IzxpH
	 l6STZZd80yCrh1Q9XVHKewN90/ZsG7MFd0WARYtJ7i1cImLTMANiACntHoy/LipvaAeOa
	 L2yRkJdJXvdTSybMDbgh9EjHrkDeo6u7IsT+xGlOLSCXkIuZIP8C0ao4V+fvQGo6LPcJD
	 8KLVIg7/u1SAVeMMrbs8UHDHi+j5WdaTZFCp7Fuyl2I5rh7hTAnYPIBA+bIxf2SxKZg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94BF5606A68B
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:36:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94BF5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MecbG3T3;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=JsfC9RUF
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pokO3564787
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:36:01 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=J6U52V7A+kFKWtxg1yqaN4Dm
	ZPFCSgk5ZcWR2cp3b/k=; b=MecbG3T3p9hLVw7/jOelhSI0Hs6kx04whgJROyET
	jvZh3LavrKRD1r7KRHwr22U8YRpaRuGUAK2pPsoXQtDe13zniMtckP13zsMy1vUm
	tGyoos/VhopB3H2tTPDfXZGp4mzvu+PeKsvMKBwZ4beb+oXM8vwGY6sziggQL59b
	rRXl7XESw16htSzE7rDsAg+SvLGb6pDG+vbQsTfsnMRqHGfJrqdLxC/vlKwcKeZW
	wMkqGE+6qsF/NmRw2i4tWqrIlsM+vC0UeOoVOj5xf6PeQikAqFygBe+tn7H1RvUH
	5kvakZDYPdbVR5DoTHyx96pTIIp8DFKI6B4Yh3kM6mc9jA==
Received: from mail-pj1-f69.google.com (mail-pj1-f69.google.com [209.85.216.69])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jpxg6rgp8-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 08:36:01 +0000 (GMT)
Received: by mail-pj1-f69.google.com with SMTP id 98e67ed59e1d1-3bba79ca13cso50013a91.1
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 00:36:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842160; x=1798446960; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=JsfC9RUF/UkSMwzEg5a4qfcv7hkNZqTrbAhYRnrk4S5f6QLDQEJI0iJh0z76FWl77X
         oa5d/4jSX8oCB4mwpd5gaEHpzjmS/5zLMTdcznPGZEcpQyMzgmJKdAg60jnvV7qbVfA2
         nPKPcx0WfhIqlIv9XK+mJOEFJs85L+uyDVhlxGqSoUHq1ID0AT03hqwxQzKCiTwMvbnl
         ZV+6qvQLVAXVKtPjw995tkCV4IFm2xeFqw5I/I97eW21KZNbsRFjQlW8UZGSiVNWURJ1
         eXviHPHxWIy+U92nQ3QYeL8xlmqqPvNNT+qofJLMKA/x5OENQofjsu2FUg8xf1vGQpTB
         7uVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842160; x=1798446960;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=J6U52V7A+kFKWtxg1yqaN4DmZPFCSgk5ZcWR2cp3b/k=;
        b=Q3CFC55sxiiouenHm/FHQZRUXGkZx42icviBlcxiNd+KduJvFiInU2u83TGdPgukE+
         k3GBX6Y58AQYqR0t5NngbbJipKWg8oLvnlHx117CoZYhXbAvMj+KSp73ZXDUjIrjjnxr
         fPoUqCMRRuKhELh3MCVNYcD1oAHczzRHE/uUBgX+nFORNH1NC2VT+Nr810ZGWqRJDp09
         WbOXgZ379UcL65Y8w5E/ZsL7AGAexpW7fT4eoX6oRjSFSaBXyoE/uVE166wBHCvdpUgv
         CH7NaoCQWSwEsj6/Jvx2kcLngE4S1Spl1hxejwSZ0D1KLGplmGGXFKtzPo+sFUCgl51k
         je/A==
X-Forwarded-Encrypted: i=1; AL+hErHlNcNs+x4WYbR9LRhim0qgenk1WpVkM3j3T3bMAOrmmX6sOE9xzyehbICrNJQ5Tub8R5CCYVm+SBVP@vger.kernel.org
X-Gm-Message-State: AB4q+uEpHJzwFF/wvU6EgWzCG670MrNnr3HCavbfcYdPbXMI01VgFArb
	Pia2InQby4RvBHmG92dK6Po2mjoN506t8I+7E7Uoj19sNaYGBr/p0FYMuJ1QhxiWT1tSs+cH8+S
	WzNIimtk2bEciWZ7hs/+8kB39A5vwzAoyMgt2wdI1npcBNq3+/PUt9kDTnJTnMU8Q
X-Gm-Gg: AZFdTZcKwLhWvUjucvJH0JQxi8Qigy7Yu6VbEJOPEFch9pFXYlJ8iASA7uJxJuGYsTl
	duwS+zqDGyue9xpHvrXS4kimU38P5zvjN+CcnkCFM9xRrJN8oMTFzEWb9wEWJyG6qUc0w1nL4II
	Fh+WgImOXla4EHE5V5OpV1iZzOoOrMh38fjakgSr+FqY5zWAwAYXm5AMBTbJfPBpENKAWl7hiIc
	QT+6hbedKnvIL3CBJIPc1ipXWGJcKBw2NIzYYJ39i26wwqKgl82QmxhIJMTn9/Jvmz/Niwm0sna
	sG0uWF8TReYUc71yx6Znolz8rptTVBK6WP3svE2Yw8BF9Rz/l9jeVA3FS7M/o5APcDkYLJlBnAc
	cUWETBBgu1Yb4FvmkVSfSqU6GkArkGS6uyZPo5u0N1OReq5RKUyhqRN3Nl1H90cVqlKtYtPZ+KM
	4oUk04e2s065yUnxysaCdTkFR2fA==
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341419a91.51.1797842159917;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
X-Received: by 2002:a17:90b:3e81:b0:3b9:b778:1907 with SMTP id 98e67ed59e1d1-3b9b7781974mr4341409a91.51.1797842159520;
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Received: from QCOM-aGQu4IUr3Y (i-global052.qualcomm.com. [199.106.103.52])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b98910d581sm9772324a91.0.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:59 -0800 (PST)
Date: Mon, 21 Dec 2026 16:35:52 +0800
From: Shawn Guo <shengchao.guo@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Deepti Jaggi <deepti.jaggi@oss.qualcomm.com>,
        Shazad Hussain <shazad.hussain@oss.qualcomm.com>,
        Bartosz Golaszewski <brgl@kernel.org>, devicetree@vger.kernel.org,
        linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org,
        Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
Subject: Re: [PATCH v3 4/6] arm64: dts: qcom: Add device tree for Lemans
 GearVM variant
Message-ID: <ayjk6Pfu4cbMIxXI@QCOM-aGQu4IUr3Y>
References: <20261031131042.1200862-1-shengchao.guo@oss.qualcomm.com>
 <20261031131042.1200862-5-shengchao.guo@oss.qualcomm.com>
 <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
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
In-Reply-To: <e889490e-a2ad-41b0-94b5-4602dd70ab73@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX2rE/Jc/2sTXB
 SBUqtIlCGPeTPd8g71GokIKFn975BeAJclxD9xU2S6OIrvGCF9h7CfZl3e/4Ri9D0z+GuB2QPiu
 M3G/pfCh2tOeCZFywwPnRfvXLQ0QG3Y=
X-Authority-Analysis: v=2.4 cv=Ev5HPicA c=1 sm=1 tr=0 ts=6b28e4f1 cx=c_pps
 a=vVfyC5vLCtgYJKYeQD43oA==:117 a=b9+bayejhc3NMeqCNyeLQQ==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=UGcRCnuf99ber1CEACMA:9 a=CjuIK1q_8ugA:10
 a=rl5im9kqc5Lf4LNbBjHf:22
X-Proofpoint-ORIG-GUID: BSwqNM2bfXf3OaWcL7bAjSrZnAxVasUK
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX4qI3NEV/vCOm
 C2Hu3fFRJxmo+HEOwhafLXmlnrAowL3zG44CvMkN4gjS71Pfi0fOHkCjPynwMfSkmM9op8fUr5c
 /B7N9wxlssLaHJcBKmqc7IhJslhwY7sTI8V3C9id4OdQK0BJ5CzuZJqVCSxGXoTfWcxkX+2u94s
 H+W48C3MORKI2TLSNQsNtLg0wb6YihCaR0R0lp84Ntrp85++m4BXbggHEr3H/lsO8HpAVfPsZEd
 dOmfygvBiKsfyC8todWAg98GwceHzO5Jkz0h/GOvLTcmWIcCb9ZwyaePOo6z4CScZyfrBeVu+7E
 WSO/8DKC7HQs10eMFWJwUyJZOpiF0WOmhmFnHlYsHNAXVeKsgw1C+4hEp/JVOVuGVrxjMR3sDzn
 zNub58IJV4MgconeHGAAtMJIL74lEEsBGALv131sG5CODS9kRsgYo35O2lN2hLEa6bXrZVnB9AO
 Yw4sWj1TGYu74wmIaow==
X-Proofpoint-GUID: BSwqNM2bfXf3OaWcL7bAjSrZnAxVasUK
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 bulkscore=0 suspectscore=0 priorityscore=1501 malwarescore=0 clxscore=1015
 adultscore=0 lowpriorityscore=0 impostorscore=0 phishscore=0 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

On Tue, Dec 01, 2026 at 11:28:34AM +0100, Konrad Dybcio wrote:
> On 10/31/26 2:10 PM, Shawn Guo wrote:
> > Add lemans-gearvm.dtsi for Lemans GearVM variant (SA8255P) that utilizes
> > firmware to configure platform resources such as clocks, interconnects
> > and TLMM.  The exception is the TLMM GPIOs that are directly controlled
> > by the kernel, e.g. PCIe EP PERST# and WAKE#.
> 
> Sashiko has some valid comments 

Sorry for the late response!

It's indeed a valid comment, which I overlooked. Thanks for flagging it.
A fix [1] is sent out.

Shawn

[1] https://lore.kernel.org/all/20261221082918.620548-1-shengchao.guo@oss.qualcomm.com/
