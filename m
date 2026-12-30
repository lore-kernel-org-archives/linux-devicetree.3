Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606669;
	b=JmFY7Q+6ZfhriZc04ID82rTrQnzHDkfsNA9M0umU2zEkzKcHX/bfZoYSSHaGY3sPEOcb
	 CKVrc0iZk4Cu9/VwyGcArovV/EosQiqxfPQoqS5cwi/TGxh5iob46koi508AnHlwSRrNk
	 mZHFW7JrEewjyzB2hkW8S3+lZh2jr8Oj7/jBX3rHKUqwEqSBuOWF5Md9CiiajsVEWWGzh
	 xWXEZxeKGiqjYCU3JRfUAkUqz0Li8b5+Dy2tZQ3y3ipWEyT14FWBLH1EIcOHAVlK2QWyO
	 W/BIkW3yMdDBiSYkx5OxtzB5cwYlpCQUo9PAo2hBxe8WVNu8zA/2fV1hftbWZTsutqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606669;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:From:
	 To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-Proofpoint-Spam-Info:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
	b=SU/gZe0XNN5fVl1FJcuWRYp9siuNinWxeeO+NTKUyI2oSv/d/eYuhy6JMHIhFrWzKV1b
	 W1G9R/Pj/dLn8Fj6fNDI77oP9fdMJe7xKDF6biMEuKAorFFN5vVCuxW95c03TBBBpVvf0
	 iCv906f5DtbryW401lwfAJyw8X5xyMeSiVjz6iE8dveDrF+rO/PQf+4NmnqLd/KUQhKgU
	 YaXP4I7DddMIryDOS1mFirp/qQ1T5Nrf5lOffLLENND/W1abzLtoVSC3xm1alcgNoQgji
	 V9DJ6sGWr2idsM4FzFHiDL51UZAhF28AKI8xL8+Ffobdn2t2wIoYP8WtSyyvMTMNyIg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 634D7606A682
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:57:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 634D7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=b2GnUXfX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=LeGoyBK+
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BTNbDxo402391
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-type:date:from:in-reply-to:message-id:mime-version
	:references:subject:to; s=qcppdkim1; bh=LInYKQHsRwry4lu6YlZfFbK6
	6VzafyEEFuXxxi0EgN4=; b=b2GnUXfXeecu5QId8Es6MILMgjvF1HMQ+JZQ1Ll9
	Fdf7uOkRN1KuTPoSues4YoybqeRsPHLbIJVv4Ou6GSOBA/7rQlUaTokkRDnsVLmt
	bb4CrZO4AhruZg7dDsFJUOMBqRxNO+meWa8p1frf/OapT9O+6RWg8Xi/44DM1Mjk
	jyruxjoCPOUr5TUN1ckhnjhviPFWbMbCih5vQyBexDDwb54kqEbqVA2gJBQ6Xf8p
	0es3N1jYXRqyg2xYVra7AuQEfdU0VNlPuep5B++qsLz3IArn22twZS7mTLcdgMLA
	vPHM4as25+0KXoeL9WF32nLnhlDHCFEroKW1unuB8iBX7w==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jvjnm1drb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Wed, 30 Dec 2026 04:57:47 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bc6bf3c93bso2494136a91.2
        for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 20:57:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798606666; x=1799211466; darn=vger.kernel.org;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=LeGoyBK+wwiROX+gVj7IK92PSPB1GuUoe6m+rrTEaBPwvSWHdY8HVzAV8/So+aePws
         aHscKm2rDFR2ZEssQH6WfzrXGl1iA69+1FFJoZeOleZms2k7bIdZB2Zwr5jMnt0wTSR6
         jm91xCpcq/sIEG3zenKdO1jnfeIok3OIVMcGMzYJoQntg5DiyHiSU/ZlATltWhKR6vj0
         fiNtoXnCFehFAD/M8Jq/WsH7mlm/b4eVCHzi5OxZzsCsdZX1WiocTeq6VAjokFms1dlm
         XofNwl0HgetV/1O2NbOIpBlspQL/3Bv/+lzURrhaJ7LetrrkOJGgEDukMbWjP7QDB3yJ
         RsTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798606666; x=1799211466;
        h=in-reply-to:content-disposition:content-type:mime-version
         :references:message-id:subject:cc:to:from:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LInYKQHsRwry4lu6YlZfFbK66VzafyEEFuXxxi0EgN4=;
        b=SpMvSPRFDCp/zbEojAkJXd8STJiJCKazsHqKnH5MBXwHcETzVR5QpXc7m0ACU7jx+J
         BPTy+nP1mqBUzqL+lzRhxlbdlYf7qIrCSYcyahoNTJ41UupGZr81QliZuixoCSYAd49B
         lp0BejEA673cuViI3XWIaMe2nVTnlcKEIEE5NI2MwWYWSY2F62RiuJn1uG8ZklkiUcId
         uWJd7owc8o1mACIDAbnG+3QG4CzcPZe2tunYwcRv4uI3syh5HTZjNRCcPjQrfs6zCtfh
         vfyTBsU2qR8k+VjX27kUXQAQOPI50HIFXqfLPn5tnVXVOUkP4SnEqr6XpJP8cFr7EIjs
         9s0Q==
X-Forwarded-Encrypted: i=1; AL+hErHAiNqOym29tSyuhiIlKVhTrKpz3SjDb0Vf8vKzqqSICuWsRmDhHnXu3Co33cKrL6PygKDpZxeKHcUz@vger.kernel.org
X-Gm-Message-State: AB4q+uEm2kcNxqhkJP0gSsvT/wnigjdgjxZc2ndvhWPVf8cc8PNCHZ+M
	ivSGzt+A/8tWWEDn+ZX3Gk0ePSAwzNdXQjkWTghA7zwL3qNnYwXHf6LcDDSk32Qiy1wJ2at9m2w
	H1navur1wdtZmesKWBAwEmGk1v6pLY1tl5AfeG+yh4DoHyA/G395EcHQaRVoUrjLp
X-Gm-Gg: AZFdTZdvK7/PdyEhCXhPeCa3EUxZ1olacDii5c1ch7RSLGwlUuAit96v6YNCK6gHh9k
	7whA7bgMaKRmCuQY9sU/aveHm+XgbQLsBps62NIyP9LkgNkBDyEecSlew8H2NbDY6Db1ca2Ao9G
	noueLFzwFUYDBegUXxsDxO+vrMKV8ZpxexXK4AvCFiEJYrQaFl3Kfzj9gwbQbBprzB3I9a8n4+q
	gkO5g8AGj94/dYYc7VeO9ZJLHgnOlvlSdKMq2JkCKB3M6SVWFcwm6CF3HSyL3mxruPUoscNC9dU
	B4dmG5vw3u9dqeYhogEm3apXs0JufmUVsH2MwUEx1Fq6tmHgm5siotCJL0F54lYZp4XsnJbD12u
	TnEoxnvt9CHrHOcPok+Qu3BMrWq4KqZocw8D42/Ts56imigY1pmgOQ6JbimbUn/0Q8fzvFYYjcS
	jANXQpssUaAg==
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069635a91.59.1798606666227;
        Tue, 29 Dec 2026 20:57:46 -0800 (PST)
X-Received: by 2002:a17:90b:2ecd:b0:3bc:6eb0:b97d with SMTP id 98e67ed59e1d1-3bc6eb0ba7emr8069615a91.59.1798606665726;
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Received: from hu-raryan-hyd.qualcomm.com ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bcdd41d7d7sm3543032a91.16.2026.12.29.20.57.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 20:57:45 -0800 (PST)
Date: Wed, 30 Dec 2026 10:27:38 +0530
From: Raj Aryan <raj.aryan@oss.qualcomm.com>
To: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
Cc: Sebastian Reichel <sre@kernel.org>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Casey Connolly <casey.connolly@linaro.org>,
        Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>,
        Lee Jones <lee@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        linux-pm@vger.kernel.org, devicetree@vger.kernel.org,
        linux-kernel@vger.kernel.org, linux-arm-msm@vger.kernel.org,
        mfd@lists.linux.dev, Rakesh Kota <rakesh.kota@oss.qualcomm.com>
Subject: Re: [PATCH v2 1/2] dt-bindings: power: supply: Add
 qcom,pm4125-charger
Message-ID: <azSPQhl1lX2tBQSo@hu-raryan-hyd.qualcomm.com>
References: <20261126-smblite-charger-for-pm4125-v2-0-20656509518b@oss.qualcomm.com>
 <20261126-smblite-charger-for-pm4125-v2-1-20656509518b@oss.qualcomm.com>
 <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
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
In-Reply-To: <82fd01b4-af5f-4ef4-9448-ece058522bf4@oss.qualcomm.com>
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX/nJDqBZTsrkH
 lHe6IQhAPg45U7MTF0ZZ/6w2LDol9GZsrs8jE0Q1bxl1gncXc29fLNwaQy1pY3XLAgqlnRPoliP
 IRlDpyX9eSIrP/zWbDg4l/booZut1ow=
X-Proofpoint-ORIG-GUID: DUgVyEZuIoOV7wk4gQlJsELELYrrKrrE
X-Authority-Analysis: v=2.4 cv=WNDqzXsR c=1 sm=1 tr=0 ts=6b348f4b cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=kj9zAlcOel0A:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=EUspDBNiAAAA:8 a=9oSqxT1CEJnnbRxnmFsA:9 a=CjuIK1q_8ugA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: DUgVyEZuIoOV7wk4gQlJsELELYrrKrrE
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjMwMDAxOSBTYWx0ZWRfX1HdHBPOX97P7
 yjFSPbWpClGay/1QCy2+Dc2Nsh+Hp7L3AHCTKupNsHOpfSxkX4YQya/rRp9dufOg+Rmlqnu84zA
 VcgN0QqTDJ8+kFxkS0ePP9s3lseyhqzDAZv7C5CkVSvcDyFSM+hU46GNW0aorYIR32ff9jaIu3X
 kvQykqGoKpM5vJxu7h8YvnPuaBGBGcUGtnAcYpubtRJ7P4iYdmA7asBNQOkNQZAbvQ5bNDGsPkQ
 8O/CafEAWL9pV6T9p8KQVLtcNOYafBSiMQWf7XZUWG547ZdLlhevDENE7TPY2OGNmvUK2p3C5Ta
 vKwYOHgWbd0afuf0k9QmeN/6Im0aUv6ouyV8/vcGLS6J4ShYfMiv2y3onJ/hHjV9Q1XOCtbua7L
 PWTh1z5aaUYp6/SPHfI1wZBT18uXWlf8ySmxS3VK2d2HYoDcX3Wx6t1cWvuyQE1mo73Si8OUdya
 cFnZihMWY2YhV4GNcrw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-29_06,2026-12-29_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 malwarescore=0 spamscore=0 priorityscore=1501 suspectscore=0 impostorscore=0
 phishscore=0 bulkscore=0 clxscore=1015 lowpriorityscore=0 adultscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612300019

On Wed, Dec 09, 2026 at 05:23:33PM +0100, Konrad Dybcio wrote:
> On 11/26/26 12:00 PM, Raj Aryan wrote:
> > PM4125 integrates the SMBLite switch-mode battery charger IP, which
> > differs enough from the SMB2 IP already supported on PMI8998/PM660
> > (separate SPMI peripheral bases per block, a different interrupt
> > set, raw ADC-based JEITA thresholds) that it has no existing binding
> > to reuse. Add one to describe it.
> > 
> > Signed-off-by: Raj Aryan <raj.aryan@oss.qualcomm.com>
> > Signed-off-by: Rakesh Kota <rakesh.kota@oss.qualcomm.com>
> > ---
> 
> [...]
> 
> > +  interrupt-names:
> > +    items:
> > +      - const: usb-plugin
> > +      - const: bat-ov
> > +      - const: wdog-bark
> > +      - const: usbin-icl-change
> 
> Downstream lists a whole bunch more interrupts, plus the USB ones
> belong to a subdevice @1300, please describe the hardware
> completely
>

ACK. I will correct this in v3.

> [...]
> 
> > +            interrupts = <0x0 0x13 0x0 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x12 0x3 IRQ_TYPE_EDGE_BOTH>,
> > +                         <0x0 0x16 0x1 IRQ_TYPE_EDGE_RISING>,
> > +                         <0x0 0x13 0x6 IRQ_TYPE_EDGE_RISING>;
> 
> The second cell spanning multiple IDs is a red flag
> 
> Konrad

ACK. I will correct this in v3.

Thanks & Regards
Raj Aryan
