Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511445;
	b=AGJiO4M05f8hAKeGReq1P/7UXCu6ms2iak5o9PtW590S9VSjC+ohjBw5U+vbkmYQlXYO
	 6l+grF30mXyBoOEEgPHZnegULHugQUVOh6tdCS6CnFBKB79lfUGJJiaxP9EtmYs7dQpbI
	 isJSXYF9ucWH3voY9puQ9c584dxLpEHiEKYUnCwn5vslRUQOTyUh4pMsDAYMCY1c4BsjM
	 j8A18k+gXczLDWpNXF3jxUDBsBfEYUrfHveR8B8HanxIMd6LWNE3MF/RxEFNPLMkmmfZD
	 HVpFJ2DWEnc6DNg6oU45SWoPQonZq/oD3w8Hng5uwbke4cXhJi3vMs1Ce3luR/mzWoA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511445;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Proofpoint-Spam-Info:
	 X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
	b=0kQwHR198D7ck0fW46aE/34/TcdhzgsRHE7RKIOw1wl8xFwslaVCJ8Ou+1SG/b2l3XZg
	 PgKlpRsCcJGPNmB3KDm8A7H9chCMoH6rNGrA+UTj8zWahEakhgDDrfA+GkfVLADd/3tn0
	 ebq2fvZ3qvYn7eLNHge/k/L96Zz/w9svn7zNBQ8WyBNQSC/J3d0AnBCRd0X5NLYY4KNSi
	 L8eTFhk63E5aWPc01LvhL4344iGTXYgxY+dxvWohNXeVoamcv4V+D5WCP7e9k/iOxFCvC
	 ea38SFdgbmN24zl9+nRF3cCy26piRyJc5RjTJS3AqUtCai9S4KhA7wdNKRcUvhh/Rlw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fb8HaaAP;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A8FE606A683
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:30:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A8FE606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=DDCntLBH;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=fb8HaaAP
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BT0B8qJ1527838
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:30:43 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=; b=DDCntLBHm/TJqxXJ
	e//pHhuQjGwx33RlSn3wzOUCTrqmrKUHNkcl638erynitDVYE1AqJ/2y5WJkfeaZ
	BsC5861OYjJDTuVOn7RoRYlOIEzr/lK+9XLy/+w2MKGXrKZY8FYV+FrHEX1Sdv0O
	6qDD74Fyz2DhRpOtAzQ6kZlM/L57wYL+HyosuI7V/ik5dleDvLSy+hZSDWrlQFZy
	CLlTgb2z/h5rrGFqMVCyi0QlpPF4jqbwdG6Iq2RtjGftzNYqvF9NC1I8kZvWUMtC
	17Xl9JQ2G7YoK/qaeW9nMNKMUoxr8qTJRro0okbCXQFOKP1GFN/6M0gSrOEFUZpV
	hE+udg==
Received: from mail-pg1-f200.google.com (mail-pg1-f200.google.com [209.85.215.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4juphn2awj-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 29 Dec 2026 02:30:43 +0000 (GMT)
Received: by mail-pg1-f200.google.com with SMTP id 41be03b00d2f7-cdaf2073b0cso3554895a12.0
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 18:30:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798511443; x=1799116243; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=fb8HaaAPgTEAVmcKzDbdZO6duVAktjXbLu9TvplnwXUQNHEkuglOLolWm8C8V/Y8Aa
         ++Vg7IDZSidcT3k0Vaustu9qgfZW/dh6lIVaH2gVUqAqyfus8Acq+F0U261DEsyT7+xr
         Xrz254ldr5Zq4x9EuQb9NY9IDp4CNThBBubR3le0FcIjYzaoyui6LO7qvKroISQ8o8BZ
         Jzf+qOEbyPj0OsJyQf4HRRVh6Y5xQAeJ0wuKZgAqR8QKtoI+8fRSSvhS68tkuSzjOQ6s
         wIeWBr3SLiQCskAmZj15v8csAEWoCQVb5fBeOIvQrdAWv7Jnf2LNQcaDCSULo+eEljt5
         +igA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798511443; x=1799116243;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4wyqCkmVqP9A01My7fb4WQFWM06i9Tem+0fQuEmrl0=;
        b=FvGjP+EB19hr63Y12dDP2ltwGes761dIkWLxo2pkNsQPMJo3QXcKMoqFxAmHONOz2d
         dns8iNJ9kw2+taJdV6ht/trGPZ10L/qiuK1s36D6SxeTi9oUxSI6G6RExU4VeB5sGVPg
         0lEXgjLOoa7mFaOAhcDLVVADVhg8OOVWLqVUFokdYy53hb+YV3p63ErWRK3T/D/cQ2Ya
         eMiMOowKeysok6gaOygWMIQZYATB91aKgj9CcGs+6KxwG+7D660VUA9ApXYMQViS1qSv
         LMkt07MN5S09lbWMqsnUuYiSfxRiqMKsjy+5ZwwP9NAoGuZuYcjZ1j5+xoNibH95BJbC
         gQmg==
X-Forwarded-Encrypted: i=1; AL+hErGI4vXj3l11fifySZAHvKc/m5KdLajhUZIRXDvuAo5uZMQajclcj3MfQ42Qh8MbljoL29FNaMOZr7pr@vger.kernel.org
X-Gm-Message-State: AB4q+uHUmwQAMw7bu9RKoQnN4APUgbiDyPgTP52pnDUWb4mMEIZ8ksFm
	rev7XcX+jdbKTfXxCUmsp0Bw8ogjzd2XXDOsfgfAWFll6ZUfVr8nPC6FRKy3H0dlvQIaRsTWf2S
	sFe34EZI3eUqqAmJhbe3jziW3UnEUZQbHuiT/I92RMeGukTLhfeB2kdCE676gyDFY
X-Gm-Gg: AZFdTZe2bMgVoTBIY5b93ixnF7zbncdKbRCHa8iuVE5n8M9/O7Sx84DuDQgOG9/Ie7r
	uRV9gT/IuWNds4T/A8WExyLJ+/J3bnja/sM39uFBfh4CVKsgH20eQOn7ulRx5ExkaAlrF8Rpwn0
	m8bXWMBFMivcK5Y2f0TOPUnchuPjYQpITOYf+6756XH0aOsH0gbjKnWreCH3Zq5IEeeIFtnINUZ
	e9gIv6gcFJzhitqSg9QNuSbIBTcHKgXhYw8ds+de7nzPL/OaHdp+esY0xIqH4qfik2d7Zg4o9En
	h9jG7CHV8ml1lnN2mBhyurmuTkvgSoJy18IKhDn+KSoJTXhOn6WHmlBlN9P4LK55jKOyvf/+hK1
	LA/rjG3jI5Ir1yvEFVlAYkJyME4dctTZIUI8JWuIL4YH5GkRgHsJzPyKcbYXhihBLZeApM3qQWo
	9KfIgd1e+WdzyfI7U2MWZ/hhmFAkt799MYuCn7CC56g7sZU+k=
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716245637.68.1798511442013;
        Mon, 28 Dec 2026 18:30:42 -0800 (PST)
X-Received: by 2002:a05:6a20:e212:b0:42e:dfa2:5a54 with SMTP id adf61e73a8af0-430de6f3ebbmr18716220637.68.1798511441533;
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4761c4dbesm5601255a12.5.2026.12.28.18.30.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 18:30:41 -0800 (PST)
Message-ID: <edf6f499-da44-4722-94e7-372418261cbb@oss.qualcomm.com>
Date: Tue, 29 Dec 2026 10:30:31 +0800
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
Subject: Re: [PATCH v6 5/6] dt-bindings: cache: Add qcom,nord-l2-cache binding
To: Krzysztof Kozlowski <krzk@kernel.org>
Cc: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
        Shanker Donthineni <sdonthineni@nvidia.com>,
        Ben Horgan
 <ben.horgan@arm.com>,
        Krzysztof Kozlowski <krzk+dt@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        Catalin Marinas
 <catalin.marinas@arm.com>,
        Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
        "Rafael J. Wysocki" <rafael@kernel.org>,
        Danilo Krummrich <dakr@kernel.org>,
        Reinette Chatre <reinette.chatre@intel.com>,
        Fenghua Yu
 <fenghuay@nvidia.com>, Jonathan Cameron <jic23@kernel.org>,
        Bjorn Andersson <andersson@kernel.org>,
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>,
        Johan Hovold <johan@kernel.org>, Conor Dooley <conor@kernel.org>,
        Abel Vesa <abelvesa@kernel.org>,
        Andre Przywara <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>
References: <20261214-mpam-resctrl-dt-knp-support-v6-0-d66399ede171@oss.qualcomm.com>
 <20261214-mpam-resctrl-dt-knp-support-v6-5-d66399ede171@oss.qualcomm.com>
 <20261215-petite-garrulous-capybara-bc37c1@quoll>
 <495dddbc-8dde-4722-bcf8-e635716876e2@oss.qualcomm.com>
 <1d476e43-c8c6-42d6-b128-da8a248a935c@kernel.org>
 <9ebb75b2-826c-4fbd-8393-743f35a4c91e@oss.qualcomm.com>
 <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
 <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
 <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <20261228-fragrant-lizard-of-fury-4dad21@quoll>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-GUID: A92_spLYKs9_4K4LLHEhtWNste_Dvm7D
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX9DuoqisuYAO4
 hMRv4DX9vdHL2MC927z3QJVJt8hwDfw3UIpzahluQ1cPgYKEGelgqErkeeuJI4HBOocrIUE4M3q
 5IMXgS3sSiJQja9l33ev5dGOOcnwhiI=
X-Authority-Analysis: v=2.4 cv=OYMNnRTY c=1 sm=1 tr=0 ts=6b331b53 cx=c_pps
 a=oF/VQ+ItUULfLr/lQ2/icg==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22
 a=4FAHaYSrOYc_Wla5-7AA:9 a=QEXdDO2ut3YA:10 a=3WC7DwWrALyhR5TkjVHa:22
X-Proofpoint-ORIG-GUID: A92_spLYKs9_4K4LLHEhtWNste_Dvm7D
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI5MDAwOSBTYWx0ZWRfX/nQ5HUw96PRg
 4CZZTj02ZYf7V1tUA1S+i+H+WzEsnHb2CDtdPcepmPU5iAEM69/M5PiRluTwcL/c2vP9JD+qkTF
 SmI895567rtdhq/ETMP3FOi4L6RTNs7krbo2ntQ06HuaGU+XE87EDRs58TvxaMoccp3Vf1mW9LL
 7leSWwUq1asSY9u/Lq5a63B/ZspIHeJhDyO2UTcK9d6jtiM9yRGRJ+PlyYn2Zk9lY5vLahLKZy/
 KQ4vmzRQFgCv5zW3wrtJvZUnP2HJmaeCfvKMCvkemK5aKnvrnTJ2NFxKiyvtvkl3h/K3FXo6s/C
 ftLdM6WTPxEDTZ7H6T8c55SYVvjCPiJ+MT/0VYsri1blz1RUtDVEeFqLoA1hC5kHIfrjZwXa6dR
 2vJWyWY7kchsIeJdn3+BfQGWG9HzPnblIvrujXnAGGB9kRBSaTwVlhfMl9Mhkn9y+CRMeXcSnfM
 Bsm7Atdr+WMasWRK3/w==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_07,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 adultscore=0 impostorscore=0 bulkscore=0 lowpriorityscore=0
 clxscore=1015 malwarescore=0 priorityscore=1501 spamscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612290009



On 12/28/2026 6:30 PM, Krzysztof Kozlowski wrote:
> On Mon, Dec 28, 2026 at 06:19:32PM +0800, Yin Li wrote:
>> Hi Krzysztof, Rob
>>
>> The link I provided previously points to an internal archive that is
>> not publicly accessible. For reference, here is Rob's earlier comment:
>>
>>> You should move the L2 cache node to the top-level, define a specific
>>> compatible for it, and keep the MSC under it.
>>>
>>> The bindings were designed without any actual h/w with MPAM hence why
>>> they are not upstream. We can still adjust them as necessary.
>>>
>>> Rob
>>
>>
>>
>>>>
>>>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>>>> of its own, so the parent and child reg properties in v6 do describe
>>>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>>>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>>>> each HN-F has its own independently programmed MPAM registers. This
>>>> illustrates the value of the parent-child model: when several MSCs
>>>> serve one logical cache, each child can describe its own register
>>>> window, while the parent identifies the cache they all serve.
>>>
>>> But you do not have this case. I do not understand how other device with
>>> different hardware and  programming interface is a reason for this binding.
>>
>> yes, the CMN-700 example wasn't a good one.
>>
>> The cache node has no address space of its own because it is a cache
>> topology node, not an MMIO device. It describes the cache hierarchy
>> through properties such as cache-level and cache-size, and is referenced
>> by CPUs through next-level-cache phandles.
>>
>> This node already existed in nord.dtsi before this series, without a
>> reg property:
>>
>>      l2_0: l2-cache {
>>              compatible = "cache";
>>              cache-level = <2>;
>>              cache-unified;
>>      };
>>
>> Therefore, the parent-child relationship here represents an association
>> between the cache and the MSC controlling it.
>>
>>
>> Based on the discussion, I see three possible DT representations:
>>
>> (a) MSC as a child of the cache node (Rob's suggestion). The cache
>>      node has no reg property and uses ranges for address translation,
>>      while the MSC child holds the MMIO reg. However, this introduces
>>      a parent node without its own address space, as you pointed out.
> 
> Sure, let's go with this one, but I do not understand how "This node
> already existed" argument is related. You have no cache@19870000 in
> nord.dtsi, have you?
> 

Hi Krzysztof,

Thanks, let's go with (a).

You're right, my earlier statement about the existing cache node was
not precise. There was no cache@19870000 in nord.dtsi before; the
existing L2 cache nodes were named l2-cache and located under their
respective CPU nodes. Moving them to the top level changes the
existing DTSI structure.

> So anyway you will need to change existing DTSI in incompatible way, but
> I acccept reasoning that MSC has separate function from cache, thus is
> distinctive device.
> 

For v7, I'll also keep the MSC as a distinct child node under the cache,
as in v6, drop reg from the cache node, and leave the MSC as the only
node with an MMIO reg. The cache node will provide address translation
through ranges. I'll update the binding accordingly.

Thanks,
Yin

> Best regards,
> Krzysztof
> 

-- 
Thx and BRs,
Yin

