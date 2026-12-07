Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675547;
	b=oQUwkS20Pr8bPi4yyXTDRtwnzhgr6uJgSVFNMWAtPl+dfBjoOy+8WWiUj1LA6PkE80Ty
	 pRqUpoFQm7+AmVUJzs4Km/4Sbs9va8Enjm4V+2ARxA16wub8Tm7uMLZgy3POhP4BH5kiU
	 GFVMu1R9odeTW/oAL1gLMZk13Wn/sn2QMjWj3ypEKmcf0QOGpJX6aiCt82fC8PeYrC2NJ
	 A6JSMAJMXIv2tpZ142GmInb8OhL5K+YU/ONuqxxX3fyf7BVjHqDmkz0TT6Ft7jWyjOWSb
	 vnk3F12yFHwSg0fmM/F+vKyx+M3stwAinGMa/nzE715ItoZzGcDlY9oXBHjqj/rEB3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675547;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
	b=x7pQ2HdciyH8oOsPtPp2iCuNrYytJ07bOdkNScs0BgUhvh6JXggWWZBcXZHcLiHF8moM
	 tcJFctWbkSuAHla167/2LszNRsvCt+t8FbJmlihSWqsVpjCNsWpJ1eo9dyjmqDRpyolXB
	 GB+jiYPZ8XxbAQaWctW0i+7jPQfOuVoMuWAVzaO/n7CTY+HjAM2/kZMZdtw5hmp5mWFK5
	 9eRr39mk6X2BLkM92Jjvaz6KYsaIKD5bRelNNYIBu/x2h9Kp0FhusFC9uUeaa3imNqouJ
	 QfAjf8BWEAGDYNi6IQg6Zq61dreho2GJM7HpAQDD6zguSNYppueBYVf7wDCj9lskkLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeRkpnG;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eG5EZXOb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF3DB606A31C
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 20:32:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF3DB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=VTeRkpnG;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=eG5EZXOb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7JVrxO4129535
	for <devicetree@vger.kernel.org>; Mon, 7 Dec 2026 20:32:25 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=; b=VTeRkpnGK2Aqqwp2
	OXSHPFoQoNSFgw5EFXdqhWmvlGSAh1W3hKybPyJ5dOrzNfUoEuoQqGVJQbOrhibl
	lzEUBhkgTvuVJ1Y0vC27vNCKdu64cEUUR22MqnpnHgWvUQLBtdO56gXMjgSssudi
	bWEMkmQgnWCSf9YufRWanEtj8Cq5kcQy+NbqF+7P+YB4RPVEK+ElHDM8uLsjkMPM
	Znuv1xwf1HfA4y7facr+vOVPvFe/lx7WLx1ilBJtmMWbWd+Weu6nMVxSsQkGrCDa
	ADBJLJY7CRn2d3gN8EH2D+sYQInZZduOauhyayuY+ZbMxmb8Vv9Wu/uqD5PfRt+O
	r+fGyA==
Received: from mail-pj1-f71.google.com (mail-pj1-f71.google.com [209.85.216.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jdtauatyu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 20:32:25 +0000 (GMT)
Received: by mail-pj1-f71.google.com with SMTP id 98e67ed59e1d1-3b4cd0f7abfso5025850a91.3
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 12:32:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796675545; x=1797280345; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=eG5EZXObbkYt+n8m2yFNv7VoQ1u9c4WL3Oscx4vSNFC2YEqPjocSuLtLNZXJcQo4mg
         WxVVuV4RqH+11+wz7LnVI8EKDoIJeC0E1sHuBHlQQWp5HTiBF6qaQVHbj0hI6AtkHMWp
         8Lf+ur67HnV3OZvVwzMO8OOwuw3siiBY1DBGk+n4OqauO0JjMJIkaSIBBbv6mFEnJDgp
         ZESANiA2ov5LwM5QSmHG8bZpY1TySKhnLjKCzeAL2g6iIlzL6jQNEfbK1zdWFo06xIWV
         rWdA5o6GauSZQJbdqTH51vnvjmXXYl6lxZBtPKFtqg0W0A3qyqaKm1ihKkItoIUI66di
         1Phg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796675545; x=1797280345;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=uYyFD1B6204hUs/TrTWZzE06o/n7NIRmeKFAylVgyQo=;
        b=p3iLWrIhaj+9IiCQaTdSrFfv1jByekTsMA+QSBp4Z3ShJKiVdLxaha36+TQ43HqNlF
         UIw1HfxSF6V0piWhLAVWPezXZnRcod55BFU4FTRC2WuR3MJUPC7zt+TcFie66K8zupSE
         wSXEsE3RUPTK+2aTSHWSBod4GErX716S3ZYcaiZ4QWKpKJR2y8IaCAcBL0svpLU8CHNq
         Ym7RzqFggg0MX7ppO5Ug+V0jAKN9i3MoXI7pYF6zwSXOVQfbEBNnNLcF1Q+/H/yJuw11
         wWnCOxF+bva/vEv60IG0n86RlahRJOmUE0wMP4XTrNDPR8WGIp3RsVX1laSRviHQUeaQ
         SfEg==
X-Forwarded-Encrypted: i=1; AL+hErEZWDLDJXgBYaXP8YUPqS9/hrE5uHt5G15UEqalUtAUHiJsFjXgG5j5K0C9evR4oWETMM2Y5q/Ere8S@vger.kernel.org
X-Gm-Message-State: AB4q+uGycs1FvyAySoAXsg/mOtHceL9QEAFGymK0AtsyGQQ+HQ/oWVVw
	IoNu3DyX3z9VmBM5xcguerCD1FOLhPxUykGBx8LGfALZSG+veDCyLHER7bOyG2ZR3aiE9ZkUdGs
	VQC9GeaWwrNVvE5pxHaDiFfm8D6ECvCLF5KM32dnhhF9IcTpQOFnA7r+GM3sbir6I
X-Gm-Gg: AZFdTZcDuFHhwdIYUwtEZrEO3dhX+GnZrnbsp/LaPGy+qCw2zuyFdOLshxk6hGkz16F
	I7ox2o1EbGSAqHEC/DruDKLs01Gn+OgUyFJvcpVBkN2hgzi6YHNO6+iiSWBBvRpr3ylorlr3LPT
	YABjKgQtr56YNrSel1aqEPgeTcKip5+01qC9NyGCijwrOhXDTunJjCP/NitO/+EcE8VklzEBQke
	NwqLJz6b/IKZPtZXw5HVlZVX2hGINFOFc/16DxWi/YPVU5fFlrnrYUy40BZiemGbJDV2mZky/8M
	8RseGP1u0AF5AtXPF8IHrpKUD1IdjsNf9RDc2Rghaf5yMydP3O4S6hWBmT5wy65dlrIcVqP81vP
	rk+7BxJB7uQn0kRQ5O29dkI3IwsC48PnZOlA96hgr+rp8uH7JZEd20LFfFYTXRpdf1hUdfU1WD0
	K7VA==
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431467a91.5.1796675544674;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
X-Received: by 2002:a17:90b:394c:b0:3b3:c4dd:5437 with SMTP id 98e67ed59e1d1-3b5e0554149mr11431446a91.5.1796675544177;
        Mon, 07 Dec 2026 12:32:24 -0800 (PST)
Received: from [192.168.0.2] ([183.83.138.158])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b84bd540d9sm756530a91.15.2026.12.07.12.32.20
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 12:32:23 -0800 (PST)
Message-ID: <fee6a6d9-1d28-4531-ab1a-94a95ac8b065@oss.qualcomm.com>
Date: Tue, 8 Dec 2026 02:02:19 +0530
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
Subject: Re: [PATCH 0/5] firmware/irqchip: Add FF-A DT interrupt support for
 donated NS SGIs
To: Marc Zyngier <maz@kernel.org>, Sudeep Holla <sudeep.holla@kernel.org>
Cc: Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org
References: <20260412-b4-ffa_ns_sgi_gicv3-v1-0-af61243eb405@kernel.org>
 <86cxzr1coz.wl-maz@kernel.org>
Content-Language: en-US
From: Kuldeep Singh <kuldeep.singh@oss.qualcomm.com>
In-Reply-To: <86cxzr1coz.wl-maz@kernel.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfX6XSjEKyJyoFZ
 AmUBoIYopu42iW9fJdB+1jH1eP+wX+awQ482gkq3wbe5XSsILSj1982t6B0r7mqHUNa9bE4DUS6
 kfS01aqoZhulzgRsrDHgqU6IhpYFS2k=
X-Proofpoint-ORIG-GUID: -Oqze3iJ2_XghPgomUpM5ui_tbRufRPL
X-Proofpoint-GUID: -Oqze3iJ2_XghPgomUpM5ui_tbRufRPL
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b1717d9 cx=c_pps
 a=UNFcQwm+pnOIJct1K4W+Mw==:117 a=wmAobgfnpG+IN+BnlS451Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=yx91gb_oNiZeI1HMLzn7:22
 a=VwQbUJbxAAAA:8 a=UpWSYu3nlW_ZY2jd_lsA:9 a=3ZKOabzyN94A:10 a=QEXdDO2ut3YA:10
 a=uKXjsCUrEbL0IQVhDsJ9:22
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA3MSBTYWx0ZWRfXxKMO8PrK0o+S
 ANh6EBOFLGX2iyczvGWBh8S2fdFTRQqsphwEDVykPuKwPvvhEEoRXlGwFkt9q4IW/ciEr0BLIZs
 EQywzeLEy7kBGRwvKebdaNlfa1DF9jzMMVw3xHcBVbqUY2Ck1u4WAN7cX08uQQub2Fah6A3gPdV
 QwUcq9uGdur0JCxMDepuSQfqeUkqAkzQVSAM/MPOr/OCmIvvuXORne2QRvTJqZx92gHM8FhDqdF
 iw06nZQjv+mGl0Si5uyU8HBzkDQVHAWVi8vchwIvy3NlVdVigXSZ+Oy4kb3812ytCTU0ttGpJ2g
 j9x5Hhg+szVcQmcnHB6JeMuJy64Nw05MFCLuVMZzRPemPrRPz/Q/5SiEDOYDo+3QMce8LaKCg5L
 QcRylWZVFmErZAr5+sRSm2Swvqu44SwdviU82sPi+MU7EvaCmJGFVCvAWIt4nBcHId/G65XthJq
 0ZK6dtC6r1kS/0BUEKA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_04,2026-12-07_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 adultscore=0 clxscore=1015 impostorscore=0 suspectscore=0 lowpriorityscore=0
 priorityscore=1501 bulkscore=0 spamscore=0 phishscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070071

On 22-04-2026 16:31, Marc Zyngier wrote:
> On Sun, 12 Apr 2026 18:04:36 +0100,
> Sudeep Holla <sudeep.holla@kernel.org> wrote:
>>
>> Hi all,
>>
>> This series wires FF-A notification interrupts up through DT using the
>> standard interrupts property on the arm,ffa node and adds the
>> required GICv3 and binding support for secure-donated non-secure SGIs.
>>
>> This has been long pending after the discussions here[1][2]. I have been
>> waiting for some ACPI story to shape up for almost an year now, but no
>> progress there. So posting this for now to start discussion on the approach
>> taken here instead of waiting for another year to sort out ACPI 😉.
>>
>> It:
>>
>> - documents secure-donated NS SGIs in the GIC DT binding
>> - teaches the GICv3 driver to accept and map those SGIs
>> - adds a DT binding for the arm,ffa firmware node
>> - updates the FF-A driver to use the arm,ffa node interrupt instead of
>>   synthesizing its own GIC mapping
>> - adds an FVP DT node using SGI 8 as the FF-A notification interrupt
>>
>> The FF-A DT lookup expects a single interrupt entry, verifies that it is
>> a per-CPU interrupt via the reported affinity mask, and cross-checks the
>> resolved Linux IRQ hwirq against the interrupt ID returned by
>> FFA_FEATURES.

I would like to reinitiate this discussion on supporting FFA
notification atleast on the Qualcomm platforms where this feature is
prerequisite for multiple upcoming features like qcomtee doorbell etc.

> 
> I haven't looked at this in any detail, but these are the additional
> issues someone needs to address:
> 
> - The GIC(v3) is dead, long live the GIC(v5)! SGIs don't exist in the
>   brave new world, so FFA needs to find new ways to signal interrupts.

There are atleast few Qualcomm platforms which are implementing GIC v3.

> 
> - FFA doesn't necessarily live in secure world, and could be
>   implemented by a hypervisor. In the context of a single security
>   domain machine (that's what a VM is), the guest *owns* all SGIs. So
>   there is absolutely nothing to donate, and this doesn't work. FFA
>   also needs fixing here.
> 
> - All of the above should work with the other firmware description
>   (Avoid Critical Periodic Interrupts). But maybe FFA is not a thing
>   on these machines? If not, it should be made explicit.
> 
> Overall, it only indicates that FFA should behave as a device, and
> use interrupts that are valid for a device.
Any recommendation to proceed?
I am willing to pursue this effort further.

-- 
Regards
Kuldeep

