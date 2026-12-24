Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798097401;
	b=MTejhh/+atMP1NqJcai6Ahlmb5C1G3XypwEbwVlzQ2dpINMg7yeRBQmjTatQ0vHg6+2/
	 UljzS0FZAdOtIeDDuaHIdvT6PFcAEnVhm9Zq/CBFqQUCIxMnt//A8TSKFUCA1DVHiNgiT
	 UxUZETVP06mcwCQAzBhsrN45vEuusJcJlLfW0PwIOce66rcw0QOwPIECqXQZKINWA4fV/
	 DyFT8rtldmKWrW/3fdmCIM1vUhQak25k7mNurNft1c00LMHQpFbtmPLQoHsWJBL+V7Kf2
	 iSFcI0LwtyBGRHYdA13pOxRxKfMHu0mPi4Aa5IXEO/zS7Q8+nMihWzTY3ZCxK25g+ww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798097401;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:
	 X-Google-Original-From:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
	b=JhVtmuXKPf9+oXgTDHYxTeqZgh95hKCLmrIFFvEzOCWw/Sshwrr+eP9LwRPwVl9usosL
	 ft3N80apPS3jkUeRbUMOBPw/Ps9UzzOZQpj7EhowCS+AMxfz7MOH/ANanTCGYt1dSfEtN
	 WeniG+MxaXY+S0RaCkxVJ+8Du9TwqeiDZ4DPWXXdqlWIntAuNqGP8kQ0PKeqWAtPIkNPA
	 xoB7zgTFMkS3DoEkDkSiojuO67oCEkE4zfNj422GmqSalOmMvVnPGAaLgQjCMWDa9Vufq
	 M8keh6lKjUiFywcG2oTTEBBlg2Hz9EwJvuZ9ggH7Y2yLlReW355uKVL1teQd4qM9R8A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b="PyDa+X/h";
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35F70606A31A
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:30:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35F70606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=PyDa+X/h;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=cglQ10zz
Received: from pps.filterd (m0279870.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BO5SlGY519507
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:30:00 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=; b=PyDa+X/h8Rm0OO13
	oiMzT3QP40yFsMZIul/VKLviGh8RfAiRO9VJGr3p82GKFyBbvV277Sym1uu1VOSi
	ECeZGS6kVlmzZMLVB4sSksFdtLbjCIRIFxP39VY3j8SHxHyWhZRzluIigfCgE13R
	1RxDZpREwRm7TJlb2t3x+pZwOWRYO1YulhiYoYxErpMsRXx1lEHiWpMD8Te0Wz7G
	Qw4OZY9/sLm4MNPeRzl6j1Y0tt1JzjWafOe8+Zemh6ZUzJ/am1gWJngZw3P9YYi8
	cDe02uSBHmo46drNWty8WBuaE9XAcjQWVCPj1va+vFRAj1JKpdthIGDYC6dZ8ljV
	qLKCcQ==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jrmamssw4-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 24 Dec 2026 07:29:59 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3bb8581b2f8so2275616a91.0
        for <devicetree@vger.kernel.org>; Wed, 23 Dec 2026 23:29:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798097399; x=1798702199; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=cglQ10zzv1VBrJdTy0PYvQZIKhBPXVjjDCl0ONkWF6gTuwdmkwuVMr8+cOx3PEZkJq
         OmCV5hhZFcH+SlxZCaQaLo1dFa9BkEQxv90i6kwkyUzfMCYOa+kFR20dqXrHSYKBnhtu
         7YL5r5KvJJjBJrEpBiFDfblimmPeazgbByBOOPusyOtHa64EaCrd7UiiiR1ePlouCkAM
         ae5d2M9iEtaMP1AchFu2jQ6cAWIjQKpstohy1wHaBmriiuaJX530n2ivOarQUL3Xlaj5
         jkFf/CKA8zQCQ5o0o05NDfdREMIIksYDRtccFJMADHlkwgK/ocoOTuFHeLojZo5gKK/W
         1+Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798097399; x=1798702199;
        h=content-transfer-encoding:content-type:in-reply-to:content-language
         :references:cc:to:subject:user-agent:mime-version:date:message-id
         :from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=TiWwR/vcD6GRXdQFZ3gjTM/2NvBqnOb5v1hp66odGYA=;
        b=qDhLsvw0fHx3iEuxikg3jQ4hTmENYvWXgneGNszWQ91PHjfIp0YXYP8ZjmXWWuKrkQ
         soQH4JADarwrL70Jg8DOM4r178MXz8Ntw6OJvQEpA6u2khMLtcyOifMUKq0Glh3UCn6r
         011yzW3AunnwxS/PF+dH+wKbvJ11T7DGJ4mTa4khw2n06IS+sOLdLxJpyn23iyotevb1
         ZpgDAZECyX5UpOB/Ia340ICnvGQVKnz+4tlXHBBIBB96H+Mqx37ZXFmetpCkY58xn6n9
         HBMkw5VXfvmQGP9KW0xb5Bp+AJpJJ+/FM0XJsg78UQh1Nz4ENPWLdxvwIxxb1AShqXpw
         PiMA==
X-Forwarded-Encrypted: i=1; AL+hErF/wKz/U5oPuyxd4KHLAVZx0E8hHfwLXoBbrmRbV9Mz5t2zcZoZ4n9FHl2GVaKO8Bx2DqO5AXLb/rtd@vger.kernel.org
X-Gm-Message-State: AB4q+uEmf2aZEnKFvJ6mgB6PYygzqJjiWqQifN06Q+DGFxc2SE/fVQ6h
	hkG3rkfP/5A8xghmd8sg3yKfAtgcIYYRuUXgHMG/nCe5jfN1jK1VtfvMl4dloDu0KqQamywfi14
	hJjmXshsWipsZxEnJygsT8n5XUNuvSIXCbIr5rzBSKT30n3DSYPD42TewKs9A/iK5
X-Gm-Gg: AZFdTZfZw4hyYbMG718O9KNzJrdPBZnYt2vgM2HydLj0fT9BeUWvRBlwWxR29xhftYk
	HkrfqJ3/njPb1Hc8o/fNEKHdQUflOjF0KbRvTNTblE0znW6mgAnGIPt/O3UV6X19erX83HS31Mj
	ndfkmwhQsYXoooQFuYVEspNxWALcJnSzhIxj0pE0dsWIfVgUEGRmlaCjDJSxdIrmdqLvTlvXL6x
	krrNpe9ArPBzuJyivtfMwE4HPT5xyy1IInxXHT+zq+O4s7TvnFsH+yUAKuhwUOiEUGhpPzQTOU5
	xBIBB4852/N1NABQT562RhLnoVVY9pgGJqYsZB+Gvq0Hhk2AhDHzWxc/Huax6mhDVQSh+aCxIA2
	c+NqcQVzmBLm5gym5bXiTuYlphTcBLa1/Y1wN8QFp4p2zP8wcClBdsn+tCXRlSY/rhaVd2+tUhG
	1nepr1F9iqru+01MGqew==
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043769a91.7.1798097398585;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
X-Received: by 2002:a17:90b:28c6:b0:3bb:97b9:9834 with SMTP id 98e67ed59e1d1-3bbbb44362amr4043739a91.7.1798097398001;
        Wed, 23 Dec 2026 23:29:58 -0800 (PST)
Received: from [10.204.79.28] ([202.46.23.25])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9b092c858sm26235788a91.15.2026.12.23.23.29.53
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 23 Dec 2026 23:29:57 -0800 (PST)
From: Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
X-Google-Original-From: Jayant Shekhar <jshekhar.shekhar@oss.qualcomm.com>
Message-ID: <60bd539c-0d91-46e8-8ffa-a8ace7724ca9@oss.qualcomm.com>
Date: Thu, 24 Dec 2026 12:59:52 +0530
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
Subject: Re: [PATCH 3/3] virtio: Add Qualcomm VirtIO transport wrapper
To: Stjepan Poljak <stjepan.poljak@gmail.com>,
        Jayant Shekhar <jayant.shekhar@oss.qualcomm.com>
Cc: "Michael S. Tsirkin" <mst@redhat.com>, Jason Wang <jasowangio@gmail.com>,
        =?UTF-8?Q?Eugenio_P=C3=A9rez?= <eperezma@redhat.com>,
        Xuan Zhuo <xuanzhuo@linux.alibaba.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Dmitry Baryshkov <lumag@kernel.org>,
        Flemin Jose <flemin.jose@oss.qualcomm.com>,
        linux-arm-msm@vger.kernel.org, virtualization@lists.linux.dev,
        devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261126-jshekhar-qcom-virtio-dcp-v1-0-7b49bda74916@oss.qualcomm.com>
 <20261126-jshekhar-qcom-virtio-dcp-v1-3-7b49bda74916@oss.qualcomm.com>
 <awmAScxDZqR8GRy5@gmail.com>
Content-Language: en-US
In-Reply-To: <awmAScxDZqR8GRy5@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfX3nNqGMfUVCQ/
 bIcorDWUJABstKDAKBUz2Vab7wAAL6fHUmoBO2rtSSu7oCDCHjwlFnzAJZnwOWy4yXgsPzS7M0g
 1yq19I6bdBZCtscWvCtvVzw2/Fy+vDQ=
X-Authority-Analysis: v=2.4 cv=ULBIjyfy c=1 sm=1 tr=0 ts=6b2cc9f8 cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=ZePRamnt/+rB5gQjfz0u9A==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=gowsoOTTUOVcmtlkKump:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=jyuMQ4daj0X3RMKbC5EA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-GUID: 3EoaHaLPs33IgXZBu9BMzfNObyZHolsJ
X-Proofpoint-ORIG-GUID: 3EoaHaLPs33IgXZBu9BMzfNObyZHolsJ
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI0MDAyOSBTYWx0ZWRfXwqMQfYVy/nqd
 jBiRaZ5MoSo88v4p5RK1/Cf5vWmNpBqVWzwM+X1HVqxo5pDHvXMzsQSoWOxLsvrCqzqb5AyxAzf
 DDt/NKO4kvpmlMjqNor4oJ88zYa/zm08QUYdq8lc5EGZDsEwigUGQFgRjfRPJ2oiKmukKWh3xvJ
 Frkoorh2Hb8nMM6lhXlX+K90Oi7wIU+qNB5JY7LPBKfv/GCT3V3Fm8oQPS8Lz//+RK1Werkfevc
 sz3lNmzVujvO3AZgNzKsqt28ZsqOFcEmIaf4S4DlhFhEFg3KZQFMGS8VqH2pow72Fffy6iCBx7A
 Zbf40LaYo+xWjku8+1oso5+4ulBbC/+oSDRIEYVIto3jZ6e+YWiKHWgqnj5O5nHSzHo5yQUbMNV
 R/BrVNTRpXHp/72zbUGfMlDkTVd5WbC7hbDlZ10+3CL2UgkHphp0umLG4BGWTZ+4To6/L+qviC0
 gJHxHLW+QchJfs893lw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-24_02,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 spamscore=0 phishscore=0 clxscore=1015 adultscore=0 lowpriorityscore=0
 bulkscore=0 priorityscore=1501 suspectscore=0 malwarescore=0 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612240029


On 27-11-2026 18:50, Stjepan Poljak wrote:
> On Thu, Nov 26, 2026 at 11:54:01AM +0530, Jayant Shekhar wrote:
> [...]
>> +static int dcp_virtio_transport_suspend(struct device *dev)
>> +{
> [...]
>> +	ret = virtio_device_freeze(&transport->mmio.vdev);
> [...]
>> +	ret = dcp_ipcc_enable_irq_wake(&transport->ipcc);
> [...]
>> +	ret = dcp_ipcc_send_power_notify(&transport->ipcc);
> Hi Jayant,
>
> I've been trying to review this patch and got a bit confused by the
> .suspend implementation. Why is the notify needed here?
>
> The rest of the code seems to imply that a power notify means "wake DCP if
> needed" (e.g. "It wakes DCP during power transitions" in virtio_qcom_dcp_ipcc.c),
> so how does that fit into .suspend? Does firmware treat the power notify here
> differently?
>
> [...]
>> +	complete(&ipcc->power_notify_done);
>> +	if (ipcc->resp_vq)
>> +		vring_interrupt(0, ipcc->resp_vq);
> As far as I could tell from your comments, rings from IPCC (separate from
> power notify) are needed when resp queues are ready. But why if we already
> have a virtio interrupt? I kind of assumed that this is what was meant in
> .suspend when you enable IRQ wake, that we may need it to wake the host,
> but while suspended the queues are already deleted and resp_vq is NULL?
> I think this also addresses the race Sashiko reported: this seems redundant
> or I don't understand this mechanism fully...


Thanks, moved away from custom transport in v4. 
https://lore.kernel.org/all/20261224-jshekhar-dcp-v4-v4-0-cc623f1deaa0@oss.qualcomm.com/


>
> Thanks,
> Stjepan
