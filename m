Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796870866;
	b=j5D9N4U6zzBMdouf2vTGY/cmdbJzGmB6Rmi3B5pCtAf6ssuqnS8xGDVK/0xQqwGhdbX3
	 YDkbcM3v/degiK1y7zOQ24l6piqi1m43hFOrEG2BxPqolXiRbwryrqhqXpRvi1enXy9KJ
	 V0iAY3zYJy+r+SQoKdwtVRUQ8vAwyv9SRZXeZWD9bjA3gggPRgZRFw3zIx1Jgeonzlaj1
	 nLId9P940p/OrokyqtVkRbSL79fKXiVDMjRldjGINeP+wk++cYtBnzpvJB/9amJxEG8Ym
	 vHNaZ1hU0E6bSw4qvzmoOYG8yYnRIuO/Sug0W7z1ph34NmPf9PLYqB3bLMlcfTJib8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796870866;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
	b=xUfcwaDpePxE1dbCiBSjcFi1LUyMgbcKwDRhpAyrYUCMMgd5ZUbuV32+ICpSR9ehv8H3
	 6ht6xigi3T3jAwB2R1JwSmbAobIlUHg5G62fMfanVBkvabcA0NfB/GBQGMtsTGCwXWqQi
	 1Q3a0acAJm/dhqIy4ucZJ8XNKnbCbBul6+ZWSRKaN5fv2HvVu2gA+Bs71R+I6I6V8QPUt
	 VWA0Se8iHhuBvb470lPUIFFmOOy6N7eIMKQqyDLap9d8p/zMH0RFL289CZqBPua0gFnhm
	 tpMwHrYA2NhxI9vMRsDBpL8srvbrYWHYjej97DUbznNchYULK5AX7YG4Ttoh9PCTJzw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye15i6Tt;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE1FUSpv;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E90FE606A682
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:47:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E90FE606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ye15i6Tt;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fE1FUSpv
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BA2ZPi7513402
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:47:42 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=; b=Ye15i6TtSmQJf9YT
	AZiTezilzspUn/NQTPyrt7DLGidocCHzm0WxOSqxB2HOapwzm7oGpFK4NsQPPmmO
	MMDn3297nOfqy0Rv5AD30XxoeNn5QT8nrEUP0NFRarP4i9MBQZoFKKpcXuZvgb2R
	pnRe6cipuXU7F54Nhi/oa9+eNn33aT9Y1qcAnBXeTuxGhLfqTtXK092QN1Z/ee0Y
	V8mVzaXx/l70OGD7Odgm4Tm29OJMHm6YUQyWsVGtMImryboyEPcc3ZzAvVLEEn6U
	VXjyzZG/G+G85LJj+I3ZwHdyE/aZSpZPLf6H3krt0d0AvCA9jrgFfke8GbW+fRaI
	EaoEpg==
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com [209.85.216.72])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jfc0k1ntb-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Thu, 10 Dec 2026 02:47:42 +0000 (GMT)
Received: by mail-pj1-f72.google.com with SMTP id 98e67ed59e1d1-3b4092b645aso1370022a91.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 18:47:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796870861; x=1797475661; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=fE1FUSpv0UOjJERmnoYTE8bDc3DQIaoIKfSKRNo0k1uGw7tolM3OO38WPmrtIvQejR
         fLkG7dobQl9KIvcCOFszrHSeH5nd5uU1QawEkMhFa555l37+bNgFxvtR+3JXqaxoj89z
         L1ipdiPBH8Uf9MubN/h5yTxEhiXo/ajfh87Nk/U7HjIisGxe6wGDJYrKMi4VEK7yj4g6
         Vbdhh5OpAI3NP3SFIl5BihBxIHPKpY1Gzy2Sn5g1uQ0iMtdZoTDgyLwGf8C9BZ4Y1qm3
         kmnBFPv2aaivLISC1ti9wHrsBzwopHHti94+QQwN9i1EDP182OAUPmx+tn/CpleuKMLV
         ciJA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796870861; x=1797475661;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=q7UNaXGvoJIN0j6eczxDwu2L27qQJHJTo8IPE5gkb0c=;
        b=nBhEICux1AniTbnF3YPyxXOd9riQE9L73J9QS9mDa3+Mffd+oNoz9RG2apAuYnrSBr
         rEd4om3JHq/KcQEHKoMngyq4cOPp9mh9OyC67/LRkDRD870EUaQO9Jw9YE59hjupMdvj
         nFKBRY6WJ8H5breNIDR5MbDq6hRJNSREedfyTseu1qWs1Yh4R06jM3WJ2gQxOv5C7h4+
         wd34LId6JPPbdO2SRFrDFoTqEWd9bh4j19d1NbBDzswPuvrFmbL2rD7UIxc0FI06/1f/
         vzYMXu2KqiWSrwb9uU/KPfRqJpi4AKYV8HBYlrfrMDDfg9DC2hDjqlWJVUmcaLoTmoMI
         aUCQ==
X-Forwarded-Encrypted: i=1; AL+hErEpsYGFxiXIT6XphqNnRh89cNI+nXDtsFL9340Fu6VB0B1RfMlitqz/yLgoapzBvVW2OOcimfLcByLR@vger.kernel.org
X-Gm-Message-State: AB4q+uGmvIW5MHDD9rf87E0+LA07evi9l1vrIDJqm+6/P8UIi54QGKYo
	6zcqDPZm2bpVSwm3hsH2zDbNfKZbQ9l2u0bYa3jvMI4pP0fDcDh37C9WDYHhG2i7sB9H/Vg9Nez
	v6xR4vYJaMcDnVRp1/7OWqc8F0zAoYnKkXx4b4so9pMgq+aXq5nfxZiwjAQRMCuUe
X-Gm-Gg: AZFdTZd5gQ9bJq2SRiz7KRXPsxzMFBSAG7E2BiIqz9/mLYZ1ay1g8n4ikhirnWJ27/u
	BChyXD5RGfz1/fLktKIlPbMQz6gQd3ackJq+ieSAM73X27SikpenpLktL+LIVRwttWQmq02xJcd
	qFuBhKLFaa4jtEzfCU4D2FE/G+XL5fXsYq7RJBA0OIBcYovPY+K/m6i8KtWe06+Bjs+WK4KAK7i
	dUMXu9hU1lmjWaEGb3iLze/DezCHBI6zqRgOQH1L/TZCXgz0jsDsKamv5yY3xLFxU12nUNPMR6o
	eD8VEFbX9pYzO6KS3PjBp/mCELQXwNgVCkHuEp+/aHoE1W5kfCy6jjWi4bbsbYx69vTX4sm6NsB
	D09qXJRoC4Rbeo+fEg3cGK8DkDV92f+i6xsk5c5pqhsZQcQGwMG8/2qJe/DoXdl1SCueFlriO1Y
	PxHbL1wt2AB471r+VgGcm+218BmWHtsz2fcFOjCg==
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816928a91.33.1796870861363;
        Wed, 09 Dec 2026 18:47:41 -0800 (PST)
X-Received: by 2002:a17:90a:e707:b0:3b4:fd89:5f97 with SMTP id 98e67ed59e1d1-3b86f3130f0mr4816907a91.33.1796870860842;
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Received: from [10.133.33.123] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b89f908e7asm574903a91.2.2026.12.09.18.47.35
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 18:47:40 -0800 (PST)
Message-ID: <b4e5bee0-ce6d-4e2e-a8d4-17e566e204bc@oss.qualcomm.com>
Date: Thu, 10 Dec 2026 10:47:34 +0800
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
Subject: Re: [PATCH v3 0/2] Add coresight nodes for the QCOM Eliza SoC
To: Suzuki K Poulose <suzuki.poulose@arm.com>,
        Mike Leach
 <mike.leach@arm.com>, James Clark <james.clark@linaro.org>,
        Leo Yan <leo.yan@arm.com>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>,
        Tingwei Zhang <tingwei.zhang@oss.qualcomm.com>,
        Yuanfang Zhang <yuanfang.zhang@oss.qualcomm.com>,
        Mao Jinlong <jinlong.mao@oss.qualcomm.com>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>
Cc: coresight@lists.linaro.org, linux-arm-kernel@lists.infradead.org,
        linux-arm-msm@vger.kernel.org, devicetree@vger.kernel.org,
        Abel Vesa <abel.vesa@oss.qualcomm.com>
References: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Language: en-US
From: Jie Gan <jie.gan@oss.qualcomm.com>
In-Reply-To: <20261209-add-coresight-nodes-for-eliza-v3-0-27c6c426b49f@oss.qualcomm.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: qeNJrvUz_3Ow-Nyci719KCm1dkrBTV7_
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfXxtcVEvEWertc
 WkGtKCLvz/VqN+D+XR5jYAMRhTSpmJmoGxL/O/fjeafdo8tWnDztJ6c+W8rGiISqREd/BKMZVAE
 DIhjGs5nO2vAXhPpWREzNm5sYCE8aUA=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjEwMDAxMCBTYWx0ZWRfX5ERpC6QmuoxU
 Hf9trlyt1X4cKMdklgZGEB+pU+MdL+VbJp3Wy2ti4oHdjWJs9w/TLlTk/MjhZwBwp19+zaFrS3V
 UyAcwqUAURb0yuH+UI41n64KmnkLrPKBjTSxtjUaXv3amprZesX6lhJ5eXdknJTWAjv3glD6iaj
 pLPGwT5jk69913uN7so6rIZt6iaHPxuZYIeU+DGvAw1Pwt3/tM3PhNC3ZnSxPoEd1mB+hQb3RVb
 e9b/7VXEaBhvywVGkComJ9ijz7Zy/Ebc8peryClV1Yk0pQ1JLV/XTZUaAO40mmBIjStnnmJXFzV
 JgOvuNlKyw7vIIe3sVDwEHiFzi7T3ipb1+dgdd1PVoa/iwrBjPQs0l84QaRwH+oJy/o6k2p8KYq
 XDrO+MYAmtoqWLIaGVV0WVIO4n1YiU+Iv/sgoOdrW+Yn7GRGuMD7Y8Bx2lYVXh5OKwWOZEoYAAV
 WVxWAW9015eYkeFQaMA==
X-Proofpoint-ORIG-GUID: qeNJrvUz_3Ow-Nyci719KCm1dkrBTV7_
X-Authority-Analysis: v=2.4 cv=LaOpeTfi c=1 sm=1 tr=0 ts=6b1a12ce cx=c_pps
 a=RP+M6JBNLl+fLTcSJhASfg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=EUspDBNiAAAA:8 a=5NgF99BxXbuS0FIPFQgA:9 a=QEXdDO2ut3YA:10
 a=iS9zxrgQBfv6-_F4QbHw:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-09_01,2026-12-09_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 phishscore=0 clxscore=1015 malwarescore=0 bulkscore=0
 suspectscore=0 adultscore=0 spamscore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612100010



On 12/9/2026 9:44 AM, Jie Gan wrote:
> Add DT nodes to enable
> ETE/TPDM/TPDA/CTI/Funnel/STM/Replicator/ETF/ETR/dummy_source/dummy_sink/CTCU
> devices on QCOM Eliza Soc.
> 
> dt-binding dependency for fixing the probe issue of the TraceNoC device.
> https://lore.kernel.org/all/20261118-fix-tracenoc-probe-v1-0-0298dc5f05ac@oss.qualcomm.com/

The dependent dt-binding patch already applied on linux-next git.

Thanks,
Jie

> 
> Signed-off-by: Jie Gan <jie.gan@oss.qualcomm.com>
> ---
> Changes in v3:
> - Collect tags from Rob and Abel.
> - Correct the placement order of the tpdm-modem-1 device.
> - Link to v2: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v2-0-48926f5a97ed@oss.qualcomm.com
> 
> Changes in v2:
> - add qcom,cmb-element-bits property for modem static tpdm devices
> - drop port2 of the wpss_replicator device as the dt-binding only allows
>    port0 and port1.
> - Link to v1: https://lore.kernel.org/r/20261124-add-coresight-nodes-for-eliza-v1-0-e1679ce78547@oss.qualcomm.com
> 
> ---
> Jie Gan (2):
>        dt-bindings: arm: qcom,coresight-ctcu: Add Eliza
>        arm64: dts: qcom: eliza: Add CoreSight debug nodes
> 
>   .../bindings/arm/qcom,coresight-ctcu.yaml          |    1 +
>   arch/arm64/boot/dts/qcom/eliza.dtsi                | 2137 ++++++++++++++++++++
>   2 files changed, 2138 insertions(+)
> ---
> base-commit: 2c0da72bad5631bda9c70dcfbe3497a0ebd9f936
> change-id: 20260902-add-coresight-nodes-for-eliza-44a20d730a78
> prerequisite-change-id: 20261118-fix-tracenoc-probe-bf8025cad2ca:v1
> prerequisite-patch-id: 1a8b6c3c6cbeffe85cf7e9ba18047b9e7f93a059
> prerequisite-patch-id: 3e735b506605c095cd5145cbbf6d05e52865b923
> prerequisite-patch-id: 54676cd3a27d629eae2579b3f806765d2d2f4596
> prerequisite-patch-id: 90f74c034275c8673d6c5b44692297a4899e4bfb
> 
> Best regards,

