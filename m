Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796931319;
	b=4eNweKYoYFfuB4/1tcEy2u8u704F/2TZkS3G97wpjlgYAdjYqUlA9FB22fhE/BIErWpD
	 +QRhzofNN2i9IpEY0fK7SdYug5O4asP4CjdLX4n/4YbMtPm/3pbfvgTU7/2UUT7rW7QtP
	 0rDGQN/LMkGR8GgPp6nIyXH9ds6caSLLrDuNdg2IXGD+kEg7lFPZ2w98+SDDXngSK2JBW
	 lfUVPSIWs+TvaZIFnEHPDIk4i9cGxpG7Z5Tw2jLO1b7tlaqq6ji2NDxix3jZRspr01hjM
	 H3A0YyvjMr+sJ66/ELqkACnY2o21c3vdQbEpahHySVYajwQoG8aLSpeifEidDR1n/UQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796931319;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:In-Reply-To:References:Organization:X-Mailer:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
	b=yyXiUnmQWF01YLD7U1Niw267ONTia+7n46OW+UO7qPKFLB3a20v8T3HdQqt9f8MgQLAj
	 V5iZPXGafR5ZWwBL9I5/X3AF1qkbC6FZ6ea3qD763y0s37Z7FA841seW0U7u4exjqm+Tj
	 X3ckKwQL0TRuBNSuLbpudqo0r6t7DKATaOWlnynC9L52tnf/2/Wz4HOSFuGQLxX3UkyOX
	 Po2yN/V3HOZHYuPmNlU+kvjphpQEXeSK1M7vonvcXP05b3nOJe5GCWuIqEvsUevBFSIHJ
	 EqxodrfxZkA/ZWF6AlBPCgOEKWNnTK1OaYcn8aCNHTkjFXjFMrf4+98TjVmuvb/ZTnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="TY/hlepZ";
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 827D0606A325
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:35:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 827D0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UsIZ0SbV;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=TY/hlepZ
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BAIGkhS3177846
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:35:18 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=; b=UsIZ0SbVGGobSHEW
	xfuSdGDBqcWGwxHnt7dqKymkUNvLRa7UdgF/Llid1z6BPIEIkhJvPgCo3fZfXV+l
	Vo/yTt6yUSb4g5mPO/W1bJQcBe67nS4L3NLvRxT37z0c8OM7d/CB51KeKu6+2Zud
	pJl1BvGoNUDLjaJ8BLLMuoA8JKKhxtj2U+YCcpof5yXTgpTTnVABcEuWMwcP7Q+S
	7NyFPJfnuNJQ4QW0vMTwhDn8BOyAQNcbXXS4jl1w3u4K9hzeUBq5vFrTPK0jHQpb
	QJIGwdAATEPzocoeYoaKmEFhhmNrbdGziWrJkJTX6uvGu++V4sIoyv2+dcis9YjF
	lr3qcg==
Received: from mail-pj1-f70.google.com (mail-pj1-f70.google.com [209.85.216.70])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfqk8k798-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 19:35:17 +0000 (GMT)
Received: by mail-pj1-f70.google.com with SMTP id 98e67ed59e1d1-3b58410c467so155763a91.1
        for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 11:35:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796931317; x=1797536117; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=TY/hlepZo0aK8EEMmDGrIY2GCxL4Bpow2qWnPQwgc8l5DPX+bu+a8vw7XA+slqOetf
         HsizxRlOaDsYn7EfqeDvzoJ0aoUhG9rhjaCXzO+Yx7sbj0jdH7WrOvSiwumAk+7FFFZd
         yllsTXegD4kCqo3UvIVT2Al2VEsAlN1cayk5mm4sO++bfEZXom3yDolBbzAiKmKhqb+y
         I0W5ByTq/FTXe1QimKezDcqWQTJF5w7gozbNDz8dKtAWYCZTenlsz9ix1Yn6uhWmTfbd
         n5rF/gHuaiCHHRTE4N/CIwgjitMrYE4t5F78fvffSOO9zoeapLjbEnDRM7I7Qdke4OF0
         gsVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796931317; x=1797536117;
        h=content-transfer-encoding:content-type:mime-version:organization
         :references:in-reply-to:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cXgg3rf9HxNaD6dniZQ8V21gXJGh4CUAUi9ECTIM0Mo=;
        b=mJxg4R4DjnAT7p0Lsb9E3qWyJBcAfjfLQ9jpRNK6m4dAoGG6Z2wTqOlc1elSBQDGNu
         +tX2vDD7+z8HINbqNGjsBSqLnQxfJj4pWV2rsVLmPKR1q+S5n2jr8cZoVqiUUbwxIt1+
         AyUc0rekKrv7e0c1ojZUxmXRyXdJ47Ee/KYVmRyi3pKBwh34sLI9duFPNEoTjg7Wc/1n
         yuVNJvNwdLPyydRXhaTI8hgr3mU4R7ur0bjaLKiZRjACfSqi+bhgqSwTf/R2EcYZXrQo
         S4iWMbKTQ1FKO16ok3wXynyYd6zRi0hR5aAwH1fCe8WRFbfK3Vf4fnCesLgeFR2BlrKz
         ErPw==
X-Forwarded-Encrypted: i=1; AL+hErFFlLpltE1RQza7JlIcqkNqvioxDOI26EZ86Er+25EHrIh71Vfnaowe7cyFeOlD6VwTsPElMF0BzEDS@vger.kernel.org
X-Gm-Message-State: AB4q+uHlprTYGX1Wr4WgxiKNdD3o1Ftc+B+o0QkkNKeksA0c+DGoXO90
	MeZIgwePrpo8Q6Bys5++QbxndbwDr4GuP6rgHXj1wxUoK1HUms3NsiC0cnvjPUBtwxMwYRtm0kP
	dTSLfRkH5I5UwPBlzDa/JD365PCtFR1MwQ+QEJ0NPgL6IQc+k9T7A3+CPsSuKVRCK
X-Gm-Gg: AZFdTZe2AGYkwXu3pALB9+dugGHW7R/1A6IXr3KrdAuTrhXU0JY+K+znBMoahDsCfYL
	pK4WOg8Um+jfP/yE6mGG88mAFJ+XhbnN9lZiuBif18BCf6llSiJBceI/DEdYCxvaNaSRy2aoILo
	A6fFugQt3Tx312EGaRvJO3w8k/vosJKgMrAwrfm8Yzlp14Ddi1eFGehazImAV1eXQLCBr91hWTz
	DlTaYXrMWeGD6VZtsEbRbupIjtt2sED4naN7Ky7b+YWkaMKpl38VyhvkQmsla/kdvg3zSTT1Fyy
	vH6zAaXsR0WNIo5Ixr73m8HvOfjG8advqrm9dYhY1TpFJqtmhcX6tFah7s/IW0vn32us4r3YckR
	sqwiL6r94qHz5Znuh0dZyRNrsQyh/r+QAWxCMyDu47ETCMoShBRFkFtWUYT1yf05FYw2GEYdoBQ
	==
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74598a91.34.1796931316987;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
X-Received: by 2002:a17:90b:2f8c:b0:3b8:a704:782d with SMTP id 98e67ed59e1d1-3b8ba801ca2mr74562a91.34.1796931316463;
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Received: from localhost ([50.35.35.18])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bbf3ad9dsm51785a91.1.2026.12.10.11.35.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 11:35:16 -0800 (PST)
Date: Thu, 10 Dec 2026 11:35:12 -0800
From: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
To: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Cc: sudeep.holla@kernel.org, cristian.marussi@arm.com, james.morse@arm.com,
        ben.horgan@arm.com, andre.przywara@arm.com, robh@kernel.org,
        krzk+dt@kernel.org, conor+dt@kernel.org, reinette.chatre@intel.com,
        fenghuay@nvidia.com, arm-scmi@vger.kernel.org,
        devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
        linux-kernel@vger.kernel.org, trilok.soni@oss.qualcomm.com,
        aiqun.yu@oss.qualcomm.com, yin.li@oss.qualcomm.com
Subject: Re: [RFC PATCH 4/4] arm_mpam: Add MPAM-Fb over SCMI transport
Message-ID: <20261210113512.000038bd@oss.qualcomm.com>
In-Reply-To: <20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
References: <20261210113420.128-1-huang.yiwei@oss.qualcomm.com>
	<20261210113420.128-5-huang.yiwei@oss.qualcomm.com>
Organization: Qualcomm
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.51; x86_64-w64-mingw32)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=UO1Ijyfy c=1 sm=1 tr=0 ts=6b1afef5 cx=c_pps
 a=0uOsjrqzRL749jD1oC5vDA==:117 a=ucCbU8Wrat84Z2cCMeoi0g==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=EUspDBNiAAAA:8 a=70Y_GNq2Di-EjvuNyF0A:9 a=CjuIK1q_8ugA:10
 a=mQ_c8vxmzFEMiUWkPHU9:22
X-Proofpoint-GUID: K_KiYNvxVewaTplSxdSjEW-u4GRN113f
X-Proofpoint-ORIG-GUID: K_KiYNvxVewaTplSxdSjEW-u4GRN113f
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX8mHyLA+M+pv2
 j8wG3r2tdLwIjdVE9mc/m6+dkgrQhcSdAdKWSa6XEXHboSOa8pe3fF64M8q4oTKE8hCykf+QHC7
 lJhE9iIouM8Tz1UbqyEKeIcgzjozw7lNlU9lv1X+8/KQ49/RR6NtmSNMc+vgKPNIj+FlH+TTDbu
 Ob/Z0SlunrQgojjdSYs/l6lhVz6p5jTs7Poe6Pf00wDc3c2uHn0I2MFNL7ZO6Ezezk2v3YNj7xI
 FAEHUI9vgZO/lp87yIVXPigxvtqbQoubzQai/Sn/Ki2ZZMh3bs12aOTA/fIKc4lnVt/ZKioOoDt
 mC1D4vKedLPsXwC0kRccnH3qAWdT3/VyH81gP3ALuFDWUvLQAbTCHNiCYU1Dm1xk7bMO5kqWuAr
 9mcrAAwG7/BNwdelI3O5pkNLdmIeDeixySPph0wdQbuRdFw2FtLRakjQWEWicuYwXXSSrgVfRaO
 sggyLWw5Jz1a2XjdENw==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDA3NyBTYWx0ZWRfX3UbtVd4VVaYN
 BmqCUYTJYhOY0d0zaKGCMobcunndUkcEOUeSmTPruFg7pyfN3iXhuppv2L06i2gx2vS/phu9wdO
 L06B/26FcsKlo+x2SlKJcrE2H97ttSQ=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 priorityscore=1501 phishscore=0 impostorscore=0 adultscore=0
 spamscore=0 lowpriorityscore=0 bulkscore=0 suspectscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100077

On Thu, 10 Dec 2026 19:34:19 +0800
Huang Yiwei <huang.yiwei@oss.qualcomm.com> wrote:

> Add support for MPAM-Fb MSCs whose registers are accessed through an
> SCMI MPAM protocol instance.
> 
> Register an SCMI driver for the MPAM protocol and associate an MSC's
> 'arm,mpam-fb' property with the matching SCMI instance. Defer MSC probing
> until that instance is available, and create a device link to order MSC
> removal before the SCMI device is removed.
> 
> Route register accesses for SCMI-backed MSCs through the SCMI protocol,
> while retaining the existing PCC path for ACPI-described MSCs. Errors
> are handled the same way as for PCC, by disabling MPAM.
> 
> As the MPAM driver is always built-in, MPAM-Fb over SCMI is only
> available when the SCMI core is built-in too.
> 
> Signed-off-by: Huang Yiwei <huang.yiwei@oss.qualcomm.com>
Just a few trivial things inline.

> diff --git a/drivers/resctrl/mpam_fb.c b/drivers/resctrl/mpam_fb.c
> index 54834052cbde..b7aa64826077 100644
> --- a/drivers/resctrl/mpam_fb.c
> +++ b/drivers/resctrl/mpam_fb.c


> +
> +static int mpam_fb_send_request(struct mpam_msc *msc, u16 reg, u32 *result,
> +				int mpam_fb_command)
> +{
> +	if (msc->iface == MPAM_IFACE_SCMI)

I'd do this as a switch. Maybe we will get more transports in future
and in general there is nothing special about SCMI vs PCC to have
one out of line and one inline.

> +		return mpam_fb_scmi_send_request(msc, reg, result,
> +						 mpam_fb_command);
> +
> +	return mpam_fb_pcc_send_request(msc, msc->fb_id, reg, result,
> +					mpam_fb_command);
> +}
> +
>  int mpam_fb_send_read_request(struct mpam_msc *msc, u16 reg, u32 *result)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, result,
> -				    MPAM_MSC_READ_CMD);
> +	return mpam_fb_send_request(msc, reg, result, MPAM_MSC_READ_CMD);
>  }
>  
>  int mpam_fb_send_write_request(struct mpam_msc *msc, u16 reg, u32 value)
>  {
> -	return mpam_fb_send_request(msc, msc->fb_id, reg, &value,
> -				    MPAM_MSC_WRITE_CMD);
> +	return mpam_fb_send_request(msc, reg, &value, MPAM_MSC_WRITE_CMD);
>  }
>  
>  /* We only support MPAM-Fb protocol version 1.x */
> @@ -227,8 +356,8 @@ int mpam_fb_check_protocol_version(struct mpam_msc *msc)
>  	u32 version;
>  	int ret;
>  
> -	ret = mpam_fb_send_request(msc, 0, 0, &version,
> -				   MPAM_PROTOCOL_VERSION_CMD);
> +	ret = mpam_fb_pcc_send_request(msc, 0, 0, &version,
> +				       MPAM_PROTOCOL_VERSION_CMD);

Please break out renames and potentially intrdocution of wrappers as
a precursor patch so we have less noise in here.

>  	if (ret)
>  		return ret;
>  

