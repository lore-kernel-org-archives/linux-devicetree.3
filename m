Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359949;
	b=ZpX5VoP4f50RjUeA+/3/0ZFf15Yl7QkBacmXZtT9n5bn5221Bib8j0ghUHJ2LyQhDXfc
	 ddFJX3ciDMS9OpKUO5kGuWOBSatUPdN9RzTh9gEL8exgpGn+YHIB1iNpFIX9C4K2xqrg0
	 Dq3eh+ek9M8w7yJhVvRh4d4z3ggFOzZ5S4bxNCVpXDWyXgOn/4ozoOHz8zqNuHrzKWEbC
	 MvNreo/6G1CkP+CtgHpJ6emXV7qHdsS3kHN0KHVP3/HWkAXLwjSL4+Iy+Fgz59/iofN8W
	 lC6DTWdpbznjbEBZU6iMy7BG+Ar3OJc0ukPjt/BTpvxc2cCHcyl7XjpMcc/S1M2iyYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359949;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
	b=eKbuKcIjw9PbD16i2bcJS2LqjGGLIbjx1wjI2q0/xQZ5De34bsjbzGDd6Wz6Mif4mMMg
	 KdzaU22mEGz6gv++0fvzV1jDC6Pjo3YWmaEaras+EdBSe8RLFmGpUpIr4ZyVwTOErwi4e
	 Ujf6OfSSE4h3qIVGXEPN/mGc5uIRDwaosX6QUzEmaBfDTvx+/LXKBltWzYFYd2Q9CrhAF
	 gdjQg9z2oARH8NS7xEBI8xbxTowy7siZa4Uqt3lUcaxYw5vEJGgRwGkzFB70zH2nVfGi7
	 bqvdfP2Sctnr4wu80kH2c4fZdhKVNTZjLh1XpxjchJCgQFcqRvI5/zsz/YGez+HG+5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10BA6606A321
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10BA6606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=UQtkmr5S;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irvdDafK
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGwUfq1407163
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=anFSG4edEgGjRlgVuXYWYbCh
	KeeOpfnH/ZSOZibO12s=; b=UQtkmr5S4/fZ2RzoK5KJWz887FpC5E86h1LonzgL
	JGMq4TT9rtJhAd8sQcG78XS/hlrrZKFBxjC8wy7/khHyWycCQ15YBo/W+4Q8WoYo
	Istx5GSrEGKo+bXoHR8Q//N4LIMwopq8275eECzezMwqk1/0KyfFD3+/+ABm1J4L
	T/FOrsh/e9KB2H3wmn3S/QLtR93L4IdgsXTToXe8Cjo9rjISNcJ0GE/ww4YoxKh1
	z9IET5iXvQX8lbOEsvq8sfe6sYfSyeTBJHqZhB+x3Mso7RN/X6hF+7M3J9KjXkRL
	VU7fDKq1UYfpGUGjGd0HXq85mK9dBGl9ItXun0MGPNM+CA==
Received: from mail-qt1-f199.google.com (mail-qt1-f199.google.com [209.85.160.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjyh0bc67-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 18:39:08 +0000 (GMT)
Received: by mail-qt1-f199.google.com with SMTP id d75a77b69052e-55e66b88b31so15961401cf.0
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 10:39:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797359947; x=1797964747; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=irvdDafKk1xrQXm7JiNvwOX9KDNEkNr/heWmCJor1Xnm9EMk2ONqusIFQBZRDjUsjI
         +osTVcfkfkZHkK9ksakrcgbghiqqjXo8azhubqfBLva3C8PI1X9VLAchReuAiDW7mZ4E
         TGeCZrpeyvjN5N6vYAB4E1YQeC8fdCjTGBIJ7cIIg+deSxwjbUip9SgGGXI4r22d5KW6
         zvrSo9aDXOPjYeW9fBAz2wSYDPySGGEUYpn17YcD6LyhwR3lCxinDpDud6kOl6jpbljd
         CoQLcy7zHHgB1x6TY4knaqGecKu/5pHEuvwGztHpaRTjykw9y5gi1WnYNPh3+FrmA86B
         dKVw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797359947; x=1797964747;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=anFSG4edEgGjRlgVuXYWYbChKeeOpfnH/ZSOZibO12s=;
        b=BCgEaUzVw0hJufQEcS5vzXhATMs+bz7aaKbl38bjW/DFLSGmZGsack6ZSQf/DhGiUn
         h+dC1xxgJ1yvDKVCCZPiL0ZRFr+BKdwtWNVhYCPq6PIJ0OHhy5yW1ZDgUjpkPNLx2TvE
         QwQIHAx4GTbK38q6VpsuLgzzS7SU5a8tyHeL6P+ZGZ2k2g0m2ckFHeaE1HnHU+CK01bD
         PzfHPJjP0XJB6kP1rCVlUUbBNI0GWddQYcB2GfYaxrLQclE6sSdwrmRCBSks/+66pZEY
         zz460MgxkoA75KDt3a8NVgPHn1xRI1xUnpxwbgmPCPLCWCkzNp8dW5z9xp8Myk5c1q/N
         6d0A==
X-Forwarded-Encrypted: i=1; AL+hErEY6xU6Vyce9sOMdsVkj48s1Ym1HubxucWHa11OECRAt7WWb7ia3ZEOWLvJsEAOHSjzMRbMvst342j5@vger.kernel.org
X-Gm-Message-State: AB4q+uHHfpz1Gvr22jgjEuaJayHvZQSwVWKcg1Y2Rh7GO4RQkzdOtkEG
	h8Zn08t+jVOqnsmnUMsLfmgA0xA66ESnyEkoKNYWxKTSGPtwjExuP6YWbP7j0C6VCBVEIlTYmMA
	sGx0DTNz8heltiZjfmuiZwC8oiLCd3HeblxB85fRNLOvctTh9v0RQ7pXPASeIyQ/O
X-Gm-Gg: AZFdTZe2nq8IP8Wf6NHgEQ8gtUacsj6RkdInQOz8H4vSWnucTtjmBOOLVnHQZYvw9bT
	qsTPnkS7JKnmghIH2yC5QpJLHQ6EnUvXJR1cFljuQ/h5TiTRnUNxVibtKYD/Ut6Ay2m3qz26s9c
	JQg09EhkU1I/50ocHL4gwHqcVmalQtMPTOb3HfSMerdG55yyD7g56wyeTuGut2rJySx7cOsvCUx
	sR6L1J9yH8HbOb9JAHObg+0bgLsppxAjGhnXKm9BOIg4mnojn6FddL616rOKH46jBlDCDKUpfdJ
	Z5jROht0cjQFpaahdd3RWoVRrpn+0fvrU8yaeiEwsJgMLrGsYIuZmxuUugLaKLaglq7POHFG6VW
	ThP8taGkoppuvUPSQOzP6d1DcKwzDuJV7+HWR2rTU1yFgcvCKBgOf5/ELxT+L6+4wsRsKDAhdIZ
	54lU7JObdwE4GQYsQD0BH7qRHp1qfnluFseyuJ1oj4EOPsKr7Uj+mYEpuxhnLha6xGQig66xTl
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620881cf.75.1797359947009;
        Tue, 15 Dec 2026 10:39:07 -0800 (PST)
X-Received: by 2002:a05:622a:354:b0:560:35c5:8e1f with SMTP id d75a77b69052e-5603dd1f711mr4620351cf.75.1797359946459;
        Tue, 15 Dec 2026 10:39:06 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c54043563csm661144e87.68.2026.12.15.10.39.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 10:39:05 -0800 (PST)
Date: Tue, 15 Dec 2026 20:39:03 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: Peter Chen <peter.chen@kernel.org>
Cc: Bartosz Golaszewski <brgl@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Linus Walleij <linusw@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Xu Yang <xu.yang_2@nxp.com>, Peng Fan <peng.fan@nxp.com>,
        Vinod Koul <vkoul@kernel.org>,
        Neil Armstrong <neil.armstrong@linaro.org>,
        Pavankumar Kondeti <quic_pkondeti@quicinc.com>,
        Stephen Boyd <stephen.boyd@linaro.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Krzysztof Kozlowski <krzk@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-gpio@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-usb@vger.kernel.org,
        linux-phy@lists.infradead.org, Greg Kroah-Hartman <gregkh@suse.de>,
        Peter Chen <peter.chen@nxp.com>
Subject: Re: [PATCH 07/10] usb: chipidea: msm: do not force the TX FIFO idle
 on HSIC instances
Message-ID: <srrfg64njsblgoypnicf4pfnwghn43jtaklq3memmkf6z3neus@3ffe4r5nxerv>
References: <20260810-msm8974-usb-hsic-v1-0-e5f93ea76ffa@oss.qualcomm.com>
 <20260810-msm8974-usb-hsic-v1-7-e5f93ea76ffa@oss.qualcomm.com>
 <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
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
In-Reply-To: <aoVRtt186dVs1sG1@hu-petche-lv.qualcomm.com>
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX0kV7CQxpxo0S
 x+hs16Zj8826+KmhInC5C0Fi7Nsw5Rh6y/QbUY+0vALpKhsIQtDz9nmSU8Qfh0/1TV01h4mVRA3
 01t6ZwmSK5quNKhN1YhMjPQkonX2onIhpMwM1Ssz6VzGhFAAx1UTCpecjrN9t7qKcYTB7GvY/Jn
 dV4kBlqw2q6mxJp5hEg9qjX6Ud8qpAsq3cmthv/tWoqkoQHBGGDaz97z5qxVWdNwYGJ0573bFmz
 LXg9ISvppeVS71AMnNL7gOHOY92oulCzKHqEYW7PRixWDso6Azail8F1cbggKPEAMb726qFa5OD
 OO+oKkthLP0yyJqJg8r0i5ZYFmFK40mYUcwKrKyWEfNHxrH96ySsokNSoG+ae9aFeKQbRyGKTXv
 79pQa9+pndMi3kOnTZriqOJKjgWD3f5AiKSLNqhZMZyCYwkcX4BtKXZ9/znxDWrErTIYzH/r4Y4
 kWr6YpQ2dVRktsxP7MQ==
X-Authority-Analysis: v=2.4 cv=TdwDJhQh c=1 sm=1 tr=0 ts=6b21894c cx=c_pps
 a=WeENfcodrlLV9YRTxbY/uA==:117 a=xqWC_Br6kY4A:10 a=kj9zAlcOel0A:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=EUspDBNiAAAA:8
 a=htviPIt9NxjZSnaBflIA:9 a=CjuIK1q_8ugA:10 a=kacYvNCVWA4VmyqE58fU:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA3NCBTYWx0ZWRfX+DssOTDIQWsF
 8iDDB3okM/bXmMvf8dNpzdxHCp95zRtHX1gYkylgK7LNLuvS22jxdNIcaaXN3GS93HeASSypMZ/
 7H9tBaM1VBVkSTwn5bABJeXfYMA4Lms=
X-Proofpoint-ORIG-GUID: roOtUv5-1sXOcriat7BX4RlGHzv1TmTm
X-Proofpoint-GUID: roOtUv5-1sXOcriat7BX4RlGHzv1TmTm
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 priorityscore=1501 adultscore=0 spamscore=0 bulkscore=0
 impostorscore=0 clxscore=1015 phishscore=0 suspectscore=0 lowpriorityscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150074

On Tue, Aug 18, 2026 at 11:48:22PM -0700, Peter Chen wrote:
> On 26-08-10 18:42:11, Dmitry Baryshkov wrote:
> > The controller reset handler unconditionally clears
> > GENCONFIG[TXFIFO_IDLE_FORCE_DIS] as a workaround for an RX buffer
> > collision issue. The vendor HSIC host driver never applies this
> 
> Why you said "vendor", it is just CI MSM glue driver.

I meant msm-3.4 kernel tree.

> 
> > workaround on the HSIC instances and leaves the bit at its power-on
> > default (set), so clearing it makes the HSIC instance diverge from the
> > known-working configuration.
> > 
> > Skip the workaround for HSIC instances, like the neighbouring
> > GENCONFIG_2 write already does.
> > 
> > Fixes: 47654a162081 ("usb: chipidea: msm: Restore wrapper settings after reset")
> > Assisted-by: Claude:claude-fable-5
> > Signed-off-by: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
> > ---
> >  drivers/usb/chipidea/ci_hdrc_msm.c | 5 +++--
> >  1 file changed, 3 insertions(+), 2 deletions(-)
> > 
> > diff --git a/drivers/usb/chipidea/ci_hdrc_msm.c b/drivers/usb/chipidea/ci_hdrc_msm.c
> > index 9a9410a814e5..69be194f8e27 100644
> > --- a/drivers/usb/chipidea/ci_hdrc_msm.c
> > +++ b/drivers/usb/chipidea/ci_hdrc_msm.c
> > @@ -108,8 +108,9 @@ static int ci_hdrc_msm_notify_event(struct ci_hdrc *ci, unsigned event)
> >  		hw_write_id_reg(ci, HS_PHY_AHB_MODE, 0xffffffff, 0x8);
> >  
> >  		/* workaround for rx buffer collision issue */
> > -		hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > -				HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> > +		if (!msm_ci->hsic)
> > +			hw_write_id_reg(ci, HS_PHY_GENCONFIG,
> > +					HS_PHY_TXFIFO_IDLE_FORCE_DIS, 0);
> 
> So, it should be a standalone bug fix?

I'm dropping this for v2.


-- 
With best wishes
Dmitry
