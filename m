Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798480232;
	b=AYflwfXFU5azc/PsHvWTfZvTPyZeukh+ladApjsCcVzS6n3a8Zjr6Y1oEl7iO88MHbgX
	 Go+9FgOrv+N9V/DqzIMcwjcJHjUNoDBJQspw8nwKvXAB51PGeHVgp9Vob02eVTawg70sx
	 H9jC/Vx+MWfcRGkS9d1qemMJVXrRCqPJSpbYTHxbo1et5RhZvuv5Ild8gllOJaxe22qlr
	 KBt4y4TI3uIJndfogB634E56GMBp+USsTtaBcaj6ExClHkv8ISdfEFpP1a3ggaytxdlUm
	 nmRdpXH/9axiux1C78fJHcmnkbjY4WZL/uFr+jnMK8V9EcK/g9uMcWSN5tle3GDLQwg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798480232;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:Content-Transfer-Encoding:In-Reply-To:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
	b=UnP1C7G9hxlyHMuE3DeiVA1oLm5sEkVtaEuBsnqOwBmzxWJOvKujmqM/XoPi5XGuI+lB
	 R4mAxMMG/GVF5pVNgzbhaIPflDvtfvapjVRhbnkS9cjDsuS71+PW+kouElFFqQRzpzSg/
	 lV42giKBri/fek1QijD+qO7BrjB+nvSVEPL3CS97REMZttUY1Xpm28qt8MukeJulXDBol
	 T1gUh2n3dXaV+uT6/eGUYJBUC4PyBxfuddA3OmnhJVxou2s4D34D/WVNsqSB/5Hqj7PI6
	 My57y0d0ZhIE2jMA7WDN7u1ht/Nw6wf02hzsIbGMqvQyXde0LEoKQKB+psFeAAsztNw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E321E606A682
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E321E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DH8umOpC;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=kQq97vTW
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BSH6l5d2602057
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:50:31 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=; b=DH8umOpChcArBSj5
	koT+vxRiabpi9ymgt8dNsWq7XZn5ESamtQDl2+YRVLyx4eznsm4tnEYI4lvwZ/N1
	a8fQKoW+HfqN3a3WXUe2d4aztB2FZ0wQG7VDTl2+bk0bxtsxSZLibksSBqv+wS7k
	cwHfVccpxiqjOuRLnIe93i8c2TTkIKpyP2J7+rxodZ+ZGQI0B7Ji0Z0hlhs7DzzH
	mmvFsiMJpHFNxr+muEFlzaWf7ptxvwWikHBAZlqYA2xaJM8xQWL2/mYEGXC6Yn6D
	5MvNtbnkuULLdA2NG/AzTFpf6jNf/OeBZ9eJey/GoEsUoPT7l53MRsyBReayk6fi
	hZSOuQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juuvs0458-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 17:50:30 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95275a70b81so1037063085a.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 09:50:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798480230; x=1799085030; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=kQq97vTWFVfZAMxDhq+37OLog2DZdRLoX4r+E+K4vyRqCJRbZrEiVnUpcjIyqwGO1M
         4P/1ClMMqWO7Ya6kiTf6Bz5V2ZeCC9t9IlrRC6/1Oid0b7GUgQiPLQTUiX7/Oh1JbhNz
         1G4NyBTAn2J8++TrJ6VNHh4Mt0DcFKJlZAnstVDmGGEEyLzmiR/TQuniYZI0yP+dya53
         9dJ/xCMHOcEx3tl5zK1ti4IwfQirnfjLj81ng2CCTwSdeJMT7/a6JccHaO1+e/Lbyl29
         EPe7ud9GpBDA9vpRxo6ICgf43Yin+GRrUg6sKN1gVBBaRDVxsWkVvaN0+yaY0/5UgX5c
         mnmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798480230; x=1799085030;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=6g7V3istbAgsO6UGOyrqP6UCCoa4iKhSexZf3YQWaqI=;
        b=f+cIULTtuZQEe2hgBLqZIj+wlrU7PI2fQu6CPYqNvrKJmaCTUby7DLHii1NYLkk9/2
         U+drXRZ35vljX90AsYsQCHfGZhAyoKHYRKu2+vRXb0/D07LC6DBz39/Vaf+5r2an73XF
         qGWWi+w/QwIe8NUTypVar2jD9wQjafqkyP+IVBbIANBf3Att3S0S/ZW7bdkkzdrxriTj
         B+DWMmfgWHoZBaR9dtT83GlMHL8S2bIu/d5UURnKU7GPrBpiZx7FasMbKV6wjOff/bo+
         88UM0R5wdQOvnyA1qcsIE5B+rCY3BPe7O6xHPk9CoSaJ6gfV+ax7cgCy90B7Wy98WRrq
         YFrQ==
X-Forwarded-Encrypted: i=1; AL+hErEqrgmZvTEOgnbpgTv2fDzZ4o65Bsc1C/cYu2A92XHSxQyiIY0XGpds5CpgPvNv6X5Z6UbBd6rIREyf@vger.kernel.org
X-Gm-Message-State: AB4q+uEp0IkED7wVtXnfro8ORdOVEOJCJpbIaavmWe5Jt6dmKim9LF/Q
	+oAznE1bDS+ttM9VpzSI3/5FDw2Ez6wpV0D9aIfR5/6+JN3euUy94y9h7HwcOdYehskCMaxHH0W
	Cc0eSxWJz9tV7uC2dA3qsLi0CTZcPzvAtfLfbVHLgsvOgddhpki+5mkJcxdG41yOl
X-Gm-Gg: AZFdTZfvDyTdqkNcctipdBK2BpBqQWVGwQuF7Ty1wZQAzUqIqKmgiUDvSYVQm0VBDuV
	LPu82BwEQISTpvb+MK4LvpN5C4v55SCnFAevic/nS6N+tP9WMYs+ghyLLk+luu7R26WDEcJoi9D
	ETyrg38hhYuIWevq48ECQRyEAF6P0zt/DLvNx6NIYnVLJLpeCiLL3J0GiZXHIUkkx4YYBq8BqqX
	7SQZEEzac1i5OQhI4ei2AozJ9C/fDHBkwERAoQPjttNFtuzE0m2cQLml01r721Q4eBAfioPh6Av
	MbjlPpv0nMK29EHAfbO1Ibxd+zAAjJqX4mggZQh1apjO4XKF8uS6LHPCwhvgqxRqTPD5SbOrUGq
	eDzcQyKTReOb+e2hUEiNAFC/+J+rjLaYisxzpCpdL/CH8pdIaesTLRC8sfB8GkJf11SgjvKZmob
	cg6DPRRs/fwLT2dT265kBINEdYXB5j92DQ9ZUB8ztjyRF54ZuTetxhvBxC2A5nutg/2BrfKhCW
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822360485a.34.1798480229814;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
X-Received: by 2002:a05:620a:46a1:b0:953:ee28:6ef2 with SMTP id af79cd13be357-955a2924816mr3822353885a.34.1798480229263;
        Mon, 28 Dec 2026 09:50:29 -0800 (PST)
Received: from umbar.lan (2001-14ba-a073-af00-264b-feff-fe8b-be8a.rev.dnainternet.fi. [2001:14ba:a073:af00:264b:feff:fe8b:be8a])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c5f8815ae7sm1125532e87.15.2026.12.28.09.50.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:50:28 -0800 (PST)
Date: Mon, 28 Dec 2026 19:50:26 +0200
From: Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>
To: =?utf-8?B?TG/Dr2M=?= Minier <loic.minier@oss.qualcomm.com>
Cc: Vinayak Katoch <vinayak.katoch@oss.qualcomm.com>,
        Srinivas Kandagatla <srini@kernel.org>,
        Ekansh Gupta <ekansh.gupta@oss.qualcomm.com>,
        Jianping Li <jianping.li@oss.qualcomm.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Arnd Bergmann <arnd@arndb.de>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        Bharath Kumar <bkumar@qti.qualcomm.com>,
        Chenna Kesava Raju <chennak@qti.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>, linux-arm-msm@vger.kernel.org,
        dri-devel@lists.freedesktop.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2 4/4] misc: fastrpc: add UAPI flags for extended IOVA
 mapping
Message-ID: <neuqvai7mfapb2pjaq2wlimcoeeautvx54xbjqhcl72fo32krr@rkyfdnxu5dbg>
References: <20261007-extended-mapping-v2-0-5dca3aa2c2d3@oss.qualcomm.com>
 <20261007-extended-mapping-v2-4-5dca3aa2c2d3@oss.qualcomm.com>
 <azKT7rGR28l-BUPo@tern>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <azKT7rGR28l-BUPo@tern>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX35ikKxIg93b0
 egbnqgZAChQ9AdLOzssWKTqCl5xLCNSEk9B6wSlaoHCqSv7a6a6wQ/abd8hEsiMXkFnpmFvBeSN
 1Ei1naHbQg/6kG/Rr4xFQB7CBb+OPaI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDA2OSBTYWx0ZWRfX1w4auOCRUzWL
 RdHt5bl5kTQ1IJ4YD6gv4dw/6sqecnOoKyjJ82kNA7ptCDXK5cdmi+dfVtmRVRJ+LtlsQbp2IJm
 mh0X58HuIRYLyFp5Wy32cRloLJHRVArNhWcieqXjxYr6JVh+LWWhEdVkvCh3N8Qv0V7mK/0djeR
 RKc5KdlcyDmkWsVQ2VQUA+nVNPVzw6vX4fazXXPJhqihUvocNWDGpagHckJ1qLMnfSjVtThFC6F
 1vettiH0MYwWpB0leT/V4q7l/DMPackzFDWJOHb0mNkt0nyR99q/TlV9gYU98MWuMVpfiIVegTf
 j25lGMWKowrIo+uQOsYc+/0umqeyGTo8HGjFABssAOL/hVSOGWRWeQ1cAA3C0YXD3EkwVluhEYd
 y9SUvjRZ/dJYBVN7+WyekJHB5z3tB+6gSNJ6G1DvSHbVOdUdRPJvPl4O7YkYLwwxQIvApTIN8Oi
 xH4kwCdaIwt6vhBI7pg==
X-Proofpoint-GUID: FRkirrFX_mCK6rv7eEXghCsfHzH6DpCD
X-Authority-Analysis: v=2.4 cv=fYM4WEQF c=1 sm=1 tr=0 ts=6b32a166 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=8nJEP1OIZ-IA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22 a=4DS3thZWZz4h6HPJQIMA:9
 a=3ZKOabzyN94A:10 a=wPNLvfGTeEIA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-ORIG-GUID: FRkirrFX_mCK6rv7eEXghCsfHzH6DpCD
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_05,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 suspectscore=0 impostorscore=0 malwarescore=0 phishscore=0
 spamscore=0 bulkscore=0 adultscore=0 lowpriorityscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280069

On Mon, Dec 28, 2026 at 05:53:02PM +0100, Loïc Minier wrote:
> Hi Vinayak,
> 
> On Wed, Oct 07, 2026 at 05:07:51PM +0530, Vinayak Katoch wrote:
> [...]
> > --- a/drivers/misc/fastrpc.c
> > +++ b/drivers/misc/fastrpc.c
> [...]
> > @@ -252,6 +257,7 @@ struct fastrpc_map {
> >  	u64 len;
> >  	u64 raddr;
> >  	u32 attr;
> > +	u32 flags;
> [...]
> 
> While rebasing this series on v7.4, I hit a conflict between this patch
> and f116b7202308 ("misc: fastrpc: avoid duplicate DMA mappings in
> fastrpc_create_maps()"), which was merged after you posted v2.
> 
> Both add a "flags" field to struct fastrpc_map, but with different
> meanings: v7.4 uses it for the internal FASTRPC_MAP_DMA_HANDLE flag,
> while this patch stores the flags from userspace in it and compares
> them when looking up an existing map. The two uses need to be kept
> apart, otherwise the comparison defeats the fix in f116b7202308, and
> userspace could set the internal flag.
> 
> For my rebase, I made the lookup only compare whether the maps are
> regular or extended, and only stored the two new extended flags from
> userspace. This is only build-tested, but I can share the patch if it
> helps for v3.

I think the current issue is the DT description. This series invents the
addresses just to fulfill what kernel / schema assumes to be required.

-- 
With best wishes
Dmitry
