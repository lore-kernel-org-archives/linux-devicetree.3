Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797057264;
	b=qXHD8nHCbncUpbi7gNjlJlAy79PgIHvKMInmUbvKAO8WW+Bov+wYOEmng2BSfSKRg4EW
	 W8L3MDN5gTHUTM0PgXqtihsy878DjcLYPzvv/36U3l2HuTAn+0QZvxilazyk+zDVoFEbL
	 K0cU5NtA0oVRH3Tf1pJHnCvBE+k8jAzK6b/QReKUVinH0HRkd3ETMLafTVOJAZQGUJ0js
	 GeGTE6maC7KXFGseSiE8gM6Gt4f+tG4nACbyAhDO7iZx8ONlwjHxRxuursvGZaY84lrut
	 gVXEYgVi+PtN8gIK8sFiASFOcz8T7neZDTqMKg4cWoDE9JTAGm6ibsofy+Q0qaV+6JA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797057264;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Date:
	 Message-ID:From:To:Cc:Subject:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-GUID:X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
	b=EPu+QRMaPaXQxdJALjkCXhHwqUXIn0JBEceVxAD/LVjscTjvu553k2o+8FkghASbOtTG
	 vMh/qHF2ZOUdP57AQfyC43VaI5Sl/TKEFIvb2lfQMCUfHB2pyapKxgL7YPBultH9luGWw
	 PO3dpPJh9p4o4m+IWDGWBiPLRLulH3NglbnZo2unMcz7Tcj1qbFBPGn78vUwtDJXTNWV9
	 kEBkCc6Jm7m0FYlHTDXzx5FXGDJe8TEc4rVRtaw/YjRQDrpN8SF1dBc7PA60TOKCXrNeL
	 Nr2piJ7lKncyFmy4Fk4GOaw7+OY+A/pi8CvKuURYLRlKb89mVNj+3d61JbEHZ7Lek/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJWSG6he;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B97AF606A31D
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B97AF606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=FP39cRQc;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=UJWSG6he
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BC593FL3810118
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:34:22 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=; b=FP39cRQc8qlbaMK7
	TH1mHmdfWMWlhj+vwtnOy/UKiQJFBHmBQwb3IbOzlZWVZCvc6iHdMDxfDEpKOQ7G
	Fdcww7m7JgI98B0Dw5Twu18iZqiwqzcexR0dpADS4pnDC082ztJUwGS4DGAXNKoH
	QLpTRHtMhYP69gSvdASvXH8kQYM+uyByTXDqHbYNegFOmdBxHkEbwPOpc8ODT9Yc
	qIP5eZfns04L4C0orKoY0A+g3xgH6eCT1JZ1eT7Ir7ScEp9b7HjDT9XFtzpOepFb
	jrTMrGOKDhzZjVUlVfEzoI/CWlSYpYB6DgBBL0KJ8DQ1H1EJK4W6Kg/tbUPANyKe
	kT6pKA==
Received: from mail-yx1-f71.google.com (mail-yx1-f71.google.com [74.125.224.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jgyk605a0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 06:34:22 +0000 (GMT)
Received: by mail-yx1-f71.google.com with SMTP id 956f58d0204a3-67bdee091feso2120283d50.3
        for <devicetree@vger.kernel.org>; Fri, 11 Dec 2026 22:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797057262; x=1797662062; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=UJWSG6heE8x7iFkSrCHeV0dU8RaHCcd1BdBqi9SyUwBdLDo5prax3xjW+PUXnjRJmb
         +W97gu1qq9sbOKZ4mowbqtt4eTZNsY+Y/ho05FeKSsxysfBFZvfgRXSG+9OiJO8h9GBt
         dz4osVgIMgfetITcE0AiqgjGVNS6m27aBHgGlclnRtuQ//J+F8K6ZeBz9dWJXb2ZKcRt
         2B1KfGnmAbJYo5JQLfL+mAUD1GH+DHC5/eOqXSrJzJIySwOSDCD5obuuXurjiqPgP+M+
         E7jq/NsejO6FJ9pU0XEUVpFsa8o8vGBv7SLJT7ofnC7+pLHnQURSbiP8DTLKLCWAO76G
         oAkw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797057262; x=1797662062;
        h=mime-version:content-transfer-encoding:content-type:references
         :in-reply-to:subject:cc:to:from:message-id:date:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAPImLgSt74yYNaUpNlgDSOlnqRtn6izYvrrUVSMp4g=;
        b=llFsyYqjpc8uBH26VETIis713xRfIChSJALKiseKe2POZTvUCbQtRic6hoWw0176jO
         ZRlWEZx2RmZ12lxVVQD97vWFRvAVyJAgG5A/DDWJ2d1MKD49rZ0jqz9jeFH74oGWpNGC
         I/gGuEfQf7VBNdL3pAWQOLcNz5ItjF7PEPrndcmNCXuOhdg1Pj+/6R6IH6s47pOCeoAq
         UyE3el3kK/Ux/rB6a6OKa5Si7P9jXsv+xGqlXoGA8rHRrfAuxodvEDHDdee3qbDwfepH
         Q8/i0E5FilUuBDEt40j7sw2iqXvU6TWTvs9BfGlOHYrh97P4wM31PzqLl1j87xv1tlR4
         b7Dw==
X-Forwarded-Encrypted: i=1; AL+hErGjUqEoyyhkeplNayaJYJQQGiG3XTaGdtMcceAEiBS5EyGG3jvw199hkeW7G+jPxOg2/QROWe/Ws344@vger.kernel.org
X-Gm-Message-State: AB4q+uGPzBIyohTIaEGbZiVeE1BfTpQPSUruTqKHVUdhBf2RRkURjWH9
	J5uWfwRC+88lHoPT6B1oqHGTedRo1RiaJGy2iE40nixzrpO5Vj7WGyELd28Db2KJB83pfGgCuKg
	5W9+W0H5egTb9fQa6bxwSzb0Eky751dmmuxgkC7hQL5CWVu/xgI34JL/G1D7SEL0i
X-Gm-Gg: AZFdTZeHqzVCPe3gp34qsJump+Lfs3JBZpcHg+G11of7byOM0SQAVY0oXo7LK8vrOOw
	qRSor2vx7jaNf121U2Efs0r5OQxdnPdFlF1fmqZ17p230tHFJiMqrlgtrPdebtiSUChxi3elnHy
	1QDAzyGWJaAgHzo3r7YaIuhnL5K4V45A39n67Aw5MCnhIlr5cZvCIkHlpWMkwvl1epwet6iu/Vu
	9SW6yiQCHPlk7kNjDeFr0ObfEWUK8WTR80dzbUwumQ1yMQokvYwgVUD0Ez9z+LjLX71NReaz+K0
	t1Ta6QEy4rWk68YX58e+eztJY6y45V9Wc3AmCfLGXlviK31oNgGwlncSfHkNLKWJDGODtCT79E5
	Fb9rBgz1aoY5W9BD6s1b1k4EpQT+TvlKezrMxuZe2CZdVIK7/F//AOdkZXjvZSTtLV5eTmIwO90
	2GaieFqE7ahPrqdpCvONKK
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211265d50.62.1797057261666;
        Fri, 11 Dec 2026 22:34:21 -0800 (PST)
X-Received: by 2002:a05:690e:408e:b0:67d:927b:5cb5 with SMTP id 956f58d0204a3-68064485affmr211260d50.62.1797057260994;
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Received: from localhost ([120.244.9.50])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-68050af3802sm2352790d50.12.2026.12.11.22.34.19
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 22:34:20 -0800 (PST)
Date: Sat, 12 Dec 2026 01:34:11 -0500
Message-ID: <dba6329fd1dcab98dc8b60f6317db599.guodong.xu@oss.qualcomm.com>
From: Guodong Xu <guodong.xu@oss.qualcomm.com>
To: Yixun Lan <dlan@kernel.org>
Cc: Junhui Liu <junhui.liu@pigmoral.tech>, Anup Patel <anup@brainfault.org>,
        Troy Mitchell <troy.mitchell@linux.spacemit.com>,
        Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>, Paul Walmsley <pjw@kernel.org>,
        Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>,
        Alexandre Ghiti <alex@ghiti.fr>, devicetree@vger.kernel.org,
        linux-riscv@lists.infradead.org, spacemit@lists.linux.dev,
        linux-kernel@vger.kernel.org
Subject:
 Re: [PATCH RFC] riscv: dts: spacemit: k3: Disable the ACLINT SSWI node
In-Reply-To: <20261207074256-GKA170650@kernel.org>
References: <20261204-k3-dts-sswi-disable-v1-1-a852d915128f@oss.qualcomm.com>
 <DNCX31CXPHLC.37WA7PGMYW1Q4@pigmoral.tech>
 <dae3d6cf369264b2aff9defe3089cb0b.guodong.xu@oss.qualcomm.com>
 <20261207072305-GKD107080@kernel.org> <20261207074256-GKA170650@kernel.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX94pUoxBWl7aG
 DTwaO+3eXPhhZrpCcLS4UodEoykV2BzNMGkVmY1jqstAEs5/N/MnnAWyU2jRl5mRRBUw+MCKxMw
 /HPiIUjf0t7qTJmlPSZnDA86b5NfY3JzjBpqymyNP/y+9XYStHEMB6HfnnWkVLagBDO2HyhrgNm
 lbu+8Fvyr3eH2E8eAQZWbPcT+XIksu28fyxygClHSlprJZU4Y/3psnazK52kLgx0je+TK8bv5Wo
 6FIOz6X2ASn4Ym2zyw9c2QKf+BLBEZPZ2OwqmyqnCE+HZIWF9Q3uX52p14uHUQEP6zfese2398r
 iK27T1D2Zgurn6qoEbp4qcGVEisb88B7yGEfIV1rimyt7SdG08F/M1vrc04Pw2Tfpb7LqXTw4VD
 8X109PrW1yFJ00nSXqnB2gA+t87yTJQMc3wtgNTWtii0IND25aKyKevlS3UeiJJfvOvTyquutZi
 Zjho9pPamCCN/BIgURA==
X-Proofpoint-GUID: Pp01OlD0Gtu0dXI3TfZwdUW4iiAYNWRw
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEyMDAyNSBTYWx0ZWRfX3+P3WU5lt1R4
 S3oUqW7Vs0JxGI06w0Ewm0QWHKZFX5GHvCYrFLvQa7YTLcuXoxpxbMaZCwC4HxnkdXDUvcLQWGJ
 sVv18F8zGDvDmx7Wi0fhQH9ZQqHRMh4=
X-Proofpoint-ORIG-GUID: Pp01OlD0Gtu0dXI3TfZwdUW4iiAYNWRw
X-Authority-Analysis: v=2.4 cv=A+P5rKWG c=1 sm=1 tr=0 ts=6b1ceaee cx=c_pps
 a=ngMg22mHWrP7m7pwYf9JkA==:117 a=38Z97H8LnFdPCfNg/9Oelg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22
 a=VwQbUJbxAAAA:8 a=qiASNBr_GpeWl76xmWkA:9 a=QEXdDO2ut3YA:10
 a=yHXA93iunegOHmWoMUFd:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-11_06,2026-12-12_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 impostorscore=0 adultscore=0 phishscore=0 spamscore=0
 bulkscore=0 lowpriorityscore=0 priorityscore=1501 suspectscore=0
 malwarescore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612120025

Hi Yixun,

On Mon, 7 Dec 2026 07:42:56 +0000, Yixun Lan wrote:
> On 07:23 Mon 07 Dec     , Yixun Lan wrote:
>> hi Guodong,
>>
> ..
>> > >> +			status = "disabled";
>> I'd suggest to set as "reserved" status which mean it should not be enabled,
>> and can you add a brief comment for it? To let people know why we are doing 
>> like this

Thanks for the review. Will do in v2: "reserved", with a comment.

>> This approach could also apply to aclint_mswi and aclint_mtimer, which are
>> not used.
>>
> Correct myself, aclint_mtimer is still used by opensbi, so keep it.

According to Junhui, aclint_mswi is used by OpenSBI too. His commit
cc6371a7f519 [1] says:

  "MSWI and MTIMER for machine-level firmware such as OpenSBI, and SSWI
  for supervisor software interrupts."

and his cover has this OpenSBI log [2]:

  Platform IPI Device         : aclint-mswi
  Platform Timer Device       : aclint-mtimer @ 24000000Hz

OpenSBI skips a node whose status is not "okay". Would you mind if I
keep both as they are in v2?

[1] https://lore.kernel.org/r/20260918-k3-aclint-v3-6-cf4fd4050e14@pigmoral.tech
[2] https://lore.kernel.org/r/20260918-k3-aclint-v3-0-cf4fd4050e14@pigmoral.tech

Guodong
