Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355661;
	b=A2U8LEdjFFWDUgr7F9zFCxp4vlBa5s2GYjXyVEcgwYK1bmo6+ukIPOPoWivakGVmHHyj
	 IKMOr/3KlLUfA2ruof5icELjKlQv4qk9HGZ/fhrmV3Ze/YSSJXsdgie2vKLFQVAg+gl4r
	 MXSETDU+HbQFCk862tY9U7RS3QdRpyyx3P3g49GnetXhSuyhbH/WaLdsn5NrYniKwCMUS
	 SFiSTDsxh7nyA8JuKiospj9qkmTAYVKgM2Y6Dq/JxEAVFozS0ph4HrOytknGYXL9pjWAm
	 Mk+ikJbOmeylK6UHui2mLnpGtBWL+ZEvgCZQPQDHZT81P/7WSa4rDx4NN9P2norFNAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355661;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Info:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
	b=H5k7ZPlTV1XG1YVpR0+0H8Xy/ySfgY+XKZhGd/NlnFvxyi/6Ba3ZjIJDfJO7UoHuOG+Q
	 xK9laRFZ5SFPIhVUSH4J+9roUX/4M67jKev0haKHHa7UlYZnlj54a87H4sOsXtscLv4Ds
	 pD0KAlh4SgVXOW0AVgvG51vKmLjXOczMz27HOvyHVDA9UmgpHuuG31+HaxAnicIViuzmX
	 Akrx9B0uoDqZFpQStZFVs74wNshIiR0Rekbb62dtTbq0aHyMMkM3bbeSZ8zLDV9TB10Wa
	 YbacBOr0Rmdkw74p241BPN+HErsJ4heIusgQVJiaECVV8gWzkNNIFbFfgU/0/qZVIDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+7NPYdb;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 60EAD606A31F
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 60EAD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=IUFHYoPX;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=f+7NPYdb
Received: from pps.filterd (m0279862.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BFGxdP23730662
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=; b=IUFHYoPXv2KKVRsH
	wYgIsdMOshUvPwASGQkcxuHDs1JXoZRfj2ek9AJO7MUDMjZ2ALeVKDE/M5QesHdd
	zDpzCpdfuJTWeLdEAlFgWUDqxdtxCiOBAwlE3hSAng1B6l8aLLIHL05ZpYia4xzM
	GGkZ9CZH5DHgwHN/IlEvUnuZ4s8tHm4tWp1R395OJJjLaj8WAZ/VTRR0X1zkxTxQ
	OGaoVgbejCeVNM3krED3Xgw5nPJPwSYEODW61UVGbnlPmjGd/MAss+cXa8Z07yKZ
	gtMje2PiklWCcZd179sWZvwdTezFVFcTqcy6Ud0EWZB/G/FGjXQN5GBJHvuhzyKK
	t2VLRA==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jk17e2kj0-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 17:27:40 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f01662579cso78107e0c.1
        for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 09:27:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797355659; x=1797960459; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=f+7NPYdbxMhNFlElQD9k2bumJWeuIMd5UbMkq1zhaWNnty1FPYxX/B6lyqY5xC1q4S
         WJp4lOvnBTX7Cc6E4QJ8GTgNvIxr1RL1ErUuNoIozl1feDhbI2cR5uAsEqSTz4INuvLh
         PNe1gBKrz1apmwzhm9nrS6bR48WanqhzaNsh2UQJ7HMbdA6aeD/ZccPin7ltyYg4bMWT
         AFAuKqDMOm5z9nzjX3ly6LPeDDXUiILsOEueYeoodBn/W/Xe8JF3q616RFVoyvhULPG/
         JUOCvZjeYTKrixndb57/CKKnO6Knz5NSsOb7SDMTkGovJilhedxoQQ37yMyLTUuKkmM3
         EUEw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355659; x=1797960459;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=YqhzpjMwdf9o9O0RDACezZuUAQ31E394QWSoAEJkCpc=;
        b=t+iKVfZSz56GQN01wBWggebzoRmLYoL2x2SM3fGxbmg7YNk7eA+jbUfvUb+mrSY8R6
         OckCvbEMFNqgDnBWcNSwO7qfJQ4OwA/CUobwDg3lz1LDdBVUOiVjLQjRJ4fPB6S5e7ZL
         jbFW5FPC9MpkiDzNxGK0hKZNzTrGzss/ccxB38zOwT15diBhx9AYnApm6jsdnglH7qja
         wzKWIORmFt6DOipJA47FEy3OXIXpYeMltF9GlVIIsYG24dgKO/foMel6kMVSAwkgBrIc
         vqMX/QI/MEUu9ooxZ96mVtI/nsM6u/plDobAlnmuxeEFXqvJcOgH0OGXBaDPfSs1uxZp
         2sfg==
X-Forwarded-Encrypted: i=1; AL+hErGJobWupwyqeW5UPUim4JZWXHvBTgytMaHp0atmXM7NlZ8k7L9MtNhl1ydL4i37lV3K5aGbJavo+7W9@vger.kernel.org
X-Gm-Message-State: AB4q+uG2Fi93m/BiwT3WaZ3G1AE7fssONLPWR93Y4jxFxEjDr6s3qxLu
	ccv05/y9c3W6D6bm7Egmo0VGwUH1Wj4PrfpHGz+FqfVB95CzgigL2DwHgo6KDs8xvo72OvNbwZg
	HD10RFlQEHU5VBcvNKzYiYI2l7pj6TYMQbVgbicXU36e6NRSae492KAhoKf+KvYP9
X-Gm-Gg: AZFdTZdkuOMb92z+zb3Hl41tIQg+nT3tcWNQ278MNg2AZbAvGsGr++iRuAUqPJYU9aU
	KvfZT08knzl2L0lIZjoYokjsMCgQG9O7ATd6chCQVIzXaZxQXGsVM2dotrvh5L2ccctBxXbYYdW
	E4i5e68hkvtowpSGZHP4niMesaSx8zg7fpV+16BerkOah2trIVmJp53uV0klLMh6YTYJTYcs3bW
	UQFNvVK98yLFf3H4Lwvu5p1FGSnQr1D4r97JYAmlCB5qm/Kxz6K+YTCir3lpolZvF7l0dx+qRSG
	WGYwEdnjLTKKlM+15TpzIVABL3UuSZEfP40eWVavaZCPlenFSwPsKLLvl0ntlQqvEr0FK1hB6tf
	HlrfbWk3pIhSJsuwZMdOAAYyy5fTDlnQslE9hulv3ouDlNqbmtx0Cvo3l4ZtPaJRkXICVNnc=
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111518137.3.1797355659446;
        Tue, 15 Dec 2026 09:27:39 -0800 (PST)
X-Received: by 2002:a05:6102:a216:20b0:7db:a33b:c095 with SMTP id ada2fe7eead31-7dbd0269627mr111495137.3.1797355658939;
        Tue, 15 Dec 2026 09:27:38 -0800 (PST)
Received: from [192.168.226.72] ([178.235.128.140])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c803625f9fsm972094a12.5.2026.12.15.09.27.33
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 15 Dec 2026 09:27:37 -0800 (PST)
Message-ID: <b5f9834e-2e28-4083-9b23-e136cada9896@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 18:27:32 +0100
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
Subject: Re: [PATCH RFC DNM 13/15] thunderbolt: Introduce Qualcomm USB4 router
 driver
To: Mika Westerberg <mika.westerberg@linux.intel.com>
Cc: Vinod Koul <vkoul@kernel.org>, Neil Armstrong
 <neil.armstrong@linaro.org>,
        Manivannan Sadhasivam <mani@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Andreas Noever <andreas.noever@gmail.com>,
        Mika Westerberg <westeri@kernel.org>,
        Yehezkel Bernat
 <YehezkelShB@gmail.com>,
        Mario Limonciello <mario.limonciello@amd.com>,
        Philipp Zabel <p.zabel@pengutronix.de>, Rob Herring <robh@kernel.org>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley
 <conor+dt@kernel.org>, linux-arm-msm@vger.kernel.org,
        linux-phy@lists.infradead.org, linux-clk@vger.kernel.org,
        linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
        devicetree@vger.kernel.org, usb4-upstream@oss.qualcomm.com
References: <20261124-topic-next-20261116-fsm-mvp-v1-0-a9b45c69cd38@oss.qualcomm.com>
 <20261124-topic-next-20261116-fsm-mvp-v1-13-a9b45c69cd38@oss.qualcomm.com>
 <20261201083618.GV953667@black.igk.intel.com>
Content-Language: en-US
From: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
In-Reply-To: <20261201083618.GV953667@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfXzn50N5eyTgQY
 iduQA5Xk3h5PrfJy7MQj2kPHDVSIxVRSQopMT7HRrlcqOVwSbxQF5iESiLj3Dl1biQISyMtovtA
 OErXM9KThWf+irbWcwhdqjKyIci4x+w=
X-Authority-Analysis: v=2.4 cv=W8atxhWk c=1 sm=1 tr=0 ts=6b21788c cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=PRfkaYvzSr8QmIIGAkY2Sg==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_K5XuSEh1TEqbUxoQ0s3:22
 a=EUspDBNiAAAA:8 a=uDzOEVib7lFyEgTn5WwA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-ORIG-GUID: Su0WrEvEpmTMUuuxshKpFq4X5WmndZ-x
X-Proofpoint-GUID: Su0WrEvEpmTMUuuxshKpFq4X5WmndZ-x
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDA2OSBTYWx0ZWRfXws+5WcOlBCl+
 uVWauwoI/02fnauxTCwVtuttcfgFlRYQRABYbodEoYSCaL1xp1oeFDNEwhEn9zkRGmfvHdVhHzq
 /L6z3stRMVzEadB7ml4oVkU8jKrh56E4to41oc7CkM4fXtSRVK8oNKKhpiNA5MA5XzfNAOHVQOj
 5pgDcQBKF3UWeCXxt7Lhx5Z3zdj011DlVfMQ+Zag2IVBtqeeACUCPX6yhcB2bJAkW1DDdZesNEH
 3VL22FxtGw6E8nnYPgMD1fYTgvYgolFkcvejUTg/YUGqqS14E4NNIjiXXb5pqJrvyAVdXwSWRwb
 MUNUc+vg7WP2wSJjxvB7y48WPvM7YHXJnoWEEEy0kDLr5bireSughqjLLa7h7+6fHdMbz+CD9VI
 5PBDYWlsyq+Y9T8JBQ2RjJDIrtLQo4Pid+eUGqX6P7l7x3iQWF8yYelrCbxdkKNlH6k9nHY5e1a
 g3IYjj7Cnv3tl01XCBQ==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-15_03,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 bulkscore=0 clxscore=1015 spamscore=0 lowpriorityscore=0
 adultscore=0 malwarescore=0 impostorscore=0 phishscore=0 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150069

On 12/1/26 9:36 AM, Mika Westerberg wrote:
> Hi,
> 
> On Tue, Nov 24, 2026 at 09:01:42PM +0100, Konrad Dybcio wrote:
>> Introduce a driver for the in-house Qualcomm USB4 router driver.
>> It consists of resource enablement, uC firmware loading and
>> communication, Type-C infrastructure and power state handling.
>>
>> Unlike many other implementations, the power state of both the router
>> and the native protocol controllers has to be manually coordinated,
>> which much of this driver ends up doing.
>>
>> Signed-off-by: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
>> ---

[...]


>> +/* ROUTER_CS registers */
>> +#define ROUTER_CS_CS_1			0x4
>> +#define ROUTER_CS_CS_5			0x14
> 
> CS_CS? And we do have ROUTER_CS alread in tb_regs.h. If these are not the
> same perhaps prefix them QCOM_ or so to avoid confusion?

I know, I know.. The router has >20 register regions, some mixing
either backdoor-access or shadow copies of standard registers with
proprietary tunables and I tried to make *any* sense out of it.

"router_cs" is the name of the region that houses the spec
registers as they are (with the correct r/w semantics etc.)

I named it like this to say "register CS_1 in the ROUTER_CS
space" lacking better ideas.

[...]


>> +/* ROUTER_CONFIG registers */
>> +#define ROUTER_CONFIG_CS_6		0x18
>> + #define CS_6_ROUTER_READY		BIT(24)
>> +#define ROUTER_CONFIG_CS_7		0x1c
>> +#define ROUTER_CONFIG_CS_8		0x20
> 
> Also ROUTER_CONFIG_CS and ROUTER_CS_CS? Its fine if these match the
> datasheet but if you invented them then I suggest rethink the naming so
> that it's not that confusing ;-)

"router_config" is the set of proprietary registers housing a
couple of backdoors to a subset of the spec registers in
router_cs and some impl-specific tunables.

The precise name of this region is ROUTER_CONFIG_PROP, should we
go that route? (pun not indended ;))

[...]

>> +	/* The router alone can't differentiate between physical and logical disconnects */
>> +	FW_CMD_PHYS_DISCONNECT = 0x6,
>> +
>> +	FW_CMD_DEPRECATED	= 0x7,
> 
> This is not used anywhere so drop it (also ditto similar if there are).

This is the only public place where the commands are enumerated,
so I thought it would be good to plug the holes. I can drop it
if you prefer.

[...]


>> +	/* The uC is either down, or about to be */
>> +	if (!qcusb4->uc_online) {
>> +		dev_warn_ratelimited(qcusb4->nhi.dev,
>> +				     "Dropping cmd=0x%x arg=0x%x, the uC is not running\n",
>> +				     msg, args);
> 
> Does this happen how often? Is ratelimited needed? Maybe this can be debug
> instead or drop completely?

This is mostly a defense against the system being in a messed
up state.. I'll drop the ratelimit but keep the warn, as I
foresee the PM flows breaking a nonzero amount of times in the
future..

[...]


>> +	if (!qcusb4->fw_ev_rb_base || !qcusb4->fw_ev_ring_size) {
> 
> How this can happen BTW?

The former can't right now I think, the latter may with a
rogue/broken firmware, but I can check for that earlier.

[...]

>> +	if (next_entry_index >= qcusb4->fw_ev_total_entry_num) {
>> +		dev_err_ratelimited(dev, "Invalid FW event index %u/%u\n",
>> +				    next_entry_index, qcusb4->fw_ev_total_entry_num);
> 
> Same question about the ratelimit here. Seems it is common to get invalid
> events from the FW?

No, i can drop the ratelimit but prefer to keep the defensive
check itself since it's externally sourced data after all

Obviously ack to all the other comments

Konrad
