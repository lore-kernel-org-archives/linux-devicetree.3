Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798453187;
	b=ZiumKPNi+UvHHA22bF1DW4FMqtG71Sm5libKuefZL/WgjbVkb2rLJLbsouFFgFUysXz4
	 KKGg/O3+kL6m7VqOZuC/UjeGNZMHfuBvWQNgztKDxSeRFY95yshOowhSJAgueG2Z9Ar8O
	 ij9sTfBwbQxiOoHh4jHWCYlEVNkb4AyqwvoGh9+vcVCnOnTaAJTIKDg7F00EhBbHOWmB6
	 lcbCixAlXXU3ZA2zP34QD0/2N1+gaIaynv2YfPFkiVsGXjjfN+r3bhfOq/+ji3pyPTA2F
	 V1AgXgEPtO5w1h4u18NEydpGxcQRxJH8uObdNtjE11uMzKsoVsHo4+rmMsMS5FwsTBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798453187;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Authority-Analysis:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-Spam-Info:
	 X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
	b=yd1TO46b7RolFZYDD/iNJ37N65jcfQTBfzoZVi1cpQnIeJ1IEbmgaavJ7ueVplP2cdT6
	 kLJh5A1pttDOwynToF6IWAa03CSg1szgb9y8r4h+u5FOBNVBz31IJYSZ0r7KHBXBjCyly
	 UQ9tFZlt1M8QA0utT5OgoaZU/n04vpp46nadDZ/BNrj5GWBMnZKE9dIYKwpgqBEfkN98q
	 e6J6liXj4cyTs0IF7aIP1slUWydhu0/qVCRgfQXMM61Rz+xnX2aa7O3V9mUxZGzQj/wzf
	 yHuJxrDp7Kvb/3iKRQ0Ng8fzFVywZw4Am32C4yMtZCee5Gltf2Ddm4A25k0RlmchoeA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbJOgBjy;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvsuK7cn;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8EEF606A31F
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8EEF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=MbJOgBjy;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gvsuK7cn
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BS7osUQ1537576
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=; b=MbJOgBjyaHYxWK/4
	sbgZcUqmBCJQztVU3iwS2Ji1XKmFCUDCVUEldAnPWEemQRGitS7ToqNIecngzP8Q
	+1GyrWAeM3U/gzl+reiMg01C0j96rzsIwwt6CuLI12x7QF4T38VAggBgzY7tYM1W
	TdnU9O6dbBJLg1zLAU9ULqglc1DlTap7BxuXSkcWw0Rh5C6LQAZyVrwVnMU5f6zm
	Vt2bd0nGe1Q+4bxtYXR7hLGQAzXSWkudLm5KeStDsilCIZlrfeIBFxq6Hwnbi78x
	PHuQ8NtnpifhVFbu17Ij1pn+l8oPvEVauza0yElTsy9Bgu6v/HoDjsylTnOocYpp
	uOHqag==
Received: from mail-pl1-f200.google.com (mail-pl1-f200.google.com [209.85.214.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jt6v9vqqu-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 10:19:46 +0000 (GMT)
Received: by mail-pl1-f200.google.com with SMTP id d9443c01a7336-2f586c53ab6so52520925ad.2
        for <devicetree@vger.kernel.org>; Mon, 28 Dec 2026 02:19:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798453185; x=1799057985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=gvsuK7cnBNms/RmW8QzIigiu6P0FPtmEkWl2IZzQyk0rCGm5/WT7ybUocC5llEeT1b
         2RHk8VKKZDErFx18pcVnsdO8Z5Bi1WwlAKb4dldRDvaj39WuKEZ5n1iVXtsYjAMkIUQt
         Aeq6TIUwhfRYxVDZ5TU+CqBpofIU6wJguojJdegQ1G6eogef6r3E3rpmwNM4B3KwQGrs
         tfw/LJDBC5f95Eu4wU0nmLnw5+wRmRW3idlQpoTnY5+gGPXNOVW9CTGyLtaYjbvRlyV9
         2SzkdrCA2dGE24Nptx642i2Ci9Nffyulg1Nx7UE9Ei7aoPLJbSu3HRiafL1LpZwNUzrG
         LEzQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798453185; x=1799057985;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=vPPrJ1c0qUFBeTelmXpguui93/lI/Bhb3VQN0vtaudU=;
        b=SAR/jpSOhWuUdkSXEGX0xFkuPKYu79E2m49bKJh1iJLRopb/VJBnJdKqVuI/g20NHq
         BqNITYU3e3OVYyni17jDVmxbmp4o2xIVdV3SDXDSuay96LLQXa+3gYrv02Zblz4mYvdZ
         5Gmhy7McVF/37ZKVi3n7PjRbDBZoYCqtKG2N7gxKxMjwd/DbMV0rfi7p3Yw19Xlr0LUO
         /hTk2LHhDhHrKGCnICakGp8MywZgSNywgN0t0msMY6s+cAAUIM3RG/azdVRqhJjqEABk
         uQsPZMvzMTyuXZhZXFpnbGGF679EeLHOVgChFGRI916s+gDbT1koMBEq34xzFZdtQ5QD
         ZYuw==
X-Forwarded-Encrypted: i=1; AL+hErGO5YV+POlY1EpWGh4BY2mjToZTTlMi9XyDYk3ogpMrP0Slzl+4crCY1GBsNhudWgGP8vyfAR6QUvNf@vger.kernel.org
X-Gm-Message-State: AB4q+uFnh5sVOYrEyKj90iuP8lLYYzvvcGx3XL6hwt6XPCaQSRXhYc+k
	sDBjEOos8ayPsI5YWNxo+N97JXNA5JCMAyz+nAbPcv9+uSuuRF+tdVW4dPDzDAGxjQDtL1rvw72
	VRqrVq1b8B15bLAuo+aWZOwNfyq4k5rNZ4QHEki6W7V1cgJ8xMCBLcKfaZ2vQeWD+
X-Gm-Gg: AZFdTZf6tT/UM7Xh3hzF+vxCNi7Wfnv9W6VVofAMxE3QLa0JCQE1GRkO5mcP+Pkj8TO
	iFgwCcoeINrup6aIh1+RLUwnQaNCFRwNHd22dyhTXSNggoX9MpFYOy5KVXDagg6M4+CMRNiSkqY
	jbSp3hgDCrrMQGNo38M70jjofogYn4ZqYIYFecLgdR/v/a+EuTzJCUB8YXzw87IQWeHewfSOZ6Q
	BuKw1Gr3npabwA3FOhQPMampH6IhCz2DVuAUZPplez7usimGsyullWxhURyprj6fBTy+Ac/kTRh
	2pKya9yP5279uioYKdcRVYmHH+2qiVPwVtX2WxcXqqDt5eb1cHDhdTcIbSzr3sOTpg7qqqQiDgX
	r03640smHoRb+d1OczJ65OjrSehrGPWCZ2sw/tMKbmQnMp7+hBUCDum7FS5/tQNy15UJ9+z+Y2N
	nWEk/T4uV/TB08kycLDlhxzZoBRpbU8jN9Fg==
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281435ad.19.1798453185347;
        Mon, 28 Dec 2026 02:19:45 -0800 (PST)
X-Received: by 2002:a17:902:ef49:b0:2e9:5eee:e085 with SMTP id d9443c01a7336-2f77210f144mr137281165ad.19.1798453184854;
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Received: from [10.133.33.50] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f71c35eb42sm163158215ad.38.2026.12.28.02.19.34
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 28 Dec 2026 02:19:44 -0800 (PST)
Message-ID: <071d577b-9470-4e20-a5e6-4ad5779f088e@oss.qualcomm.com>
Date: Mon, 28 Dec 2026 18:19:32 +0800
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
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <ee1eeb32-e564-4c11-aa3b-bed9cdba0d13@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Authority-Analysis: v=2.4 cv=BKgmP1QG c=1 sm=1 tr=0 ts=6b3237c2 cx=c_pps
 a=IZJwPbhc+fLeJZngyXXI0A==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22
 a=pGLkceISAAAA:8 a=r70AqEhSRyml7NpAEtoA:9 a=QEXdDO2ut3YA:10 a=s5zKW874KtQA:10
 a=uG9DUKGECoFWVXl0Dc02:22
X-Proofpoint-ORIG-GUID: KRTq_BiuVgkafaHWAv_YAza3e5i9x9uV
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX5++G1SYR+Fxw
 6+xxMeWVpFpBGXx+leqBgBnLUlpEXL9Y3mPrq2MPTRPryjN8JnijuMYPP4kk4Y+935A0ux7tA80
 JU/5d/QlJ+FbcHX5oV9Og5Uj7zOvnhKYGnx9qyvdGBJMaydUCg62DmLrodJhy5iVjvcDk8Gsstu
 RwlqTAhTOON+NRN2iMt6I012BoyTnU9zXlXVnvH4w5dLCEd5jSP/f3A0rlHpBiDj+syBCLntgcw
 /SyXvNiN1DKuI+EFchveVv/sVGbe5ySE2s5WBVP6PTIKDRUDG1Xn88i+gqj2NNowYR+qqAqwJ7B
 J2sr8ZJmzK6cMcUwCPixflQZ1UDorlLo1N/KorSg5IDADZBxwNDm/wpY5Ssr9adG9bdG+ThnFmy
 RW6qsMY9fNB//dIYBslB1STZd4fdudnpCImhJHfOAi4heX1SWeV0wFnRzHYGbcm83x88wElOMfY
 o8CoDVdwaE0R713R8LA==
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI4MDAzOSBTYWx0ZWRfX7F4+oPNJpZfk
 KJd/4e7kEy9a30Uv64v04OHY2wvqIStYzpdVJBJWpUoOAbGX1XzmLSdoEMwu4Enlm1wvAOTgdTB
 Xm5A/iuft25Cf1askUdSNROZ9nHWpwg=
X-Proofpoint-GUID: KRTq_BiuVgkafaHWAv_YAza3e5i9x9uV
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-28_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 adultscore=0 lowpriorityscore=0 impostorscore=0 suspectscore=0
 clxscore=1015 malwarescore=0 bulkscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612280039



On 12/18/2026 12:58 PM, Krzysztof Kozlowski wrote:
> On 18/12/2026 03:32, Yin Li wrote:
>>
>>
>> On 12/16/2026 3:35 PM, Krzysztof Kozlowski wrote:
>>> On 15/12/2026 08:03, Yin Li wrote:
>>>>>> +        msc@0 {
>>>>>> +            compatible = "arm,mpam-msc";
>>>>>> +            reg = <0x0 0x2000>;
>>>>>
>>>>> So the same address space as parent meaning it is not a separate device.
>>>>>
>>>>> No need for child node at all.
>>>>>
>>>>
>>>> Hi Krzysztof,
>>>>
>>>> On Nord, the MSC is a hardware sub-block of the L2 cache, and that
>>>> window contains only MSC registers.
>>>
>>> How exactly can it be sub-block, if parent has no address space, but
>>> child does?
>>>
>>
>> Hi Krzysztof, Rob
>>
>> Sorry for the slow reply. We've been discussing how best to describe
>> the L2 cache and its MSC in DT.
>>
>> This series supports both cache and memory-controller MSCs. For Nord,
>> the MSC is integrated into the L2 cache. Describing it as a child of
>> the cache makes it clear which cache it controls and distinguishes it
>> from a standalone memory-controller MSC. Combining the two into a
>> single node would no longer explicitly show that the MSC is a
>> sub-block of the L2 cache.
>>
>> In an earlier revision, we moved the MSC onto the MMIO bus and used an
>> arm,mpam-device phandle to reference the cache. Rob suggested moving the
>> L2 cache node to the root, giving it a specific compatible, and keeping
>> the MSC as its child. That's how we arrived at the current layout.
>>
>> http://shc-kerarch-hyd:8080/kernel_archive/CAL_JsqKqqL5e=6x55y6vvFX6fhEHoDQqCb0XSznzBzMUfuBLVw@mail.gmail.com/
> 
> That's some odd domain you use.
> 

Hi Krzysztof, Rob

The link I provided previously points to an internal archive that is
not publicly accessible. For reference, here is Rob's earlier comment:

 > You should move the L2 cache node to the top-level, define a specific
 > compatible for it, and keep the MSC under it.
 >
 > The bindings were designed without any actual h/w with MPAM hence why
 > they are not upstream. We can still adjust them as necessary.
 >
 > Rob



>>
>> On Nord, each L2 cache has a single MSC and no separate MMIO window
>> of its own, so the parent and child reg properties in v6 do describe
>> the same window. Arm's MPAM Hardware Guide [1] gives a useful contrast:
>> the CMN-700 system-level cache is split into slices, one per HN-F, and
>> each HN-F has its own independently programmed MPAM registers. This
>> illustrates the value of the parent-child model: when several MSCs
>> serve one logical cache, each child can describe its own register
>> window, while the parent identifies the cache they all serve.
> 
> But you do not have this case. I do not understand how other device with
> different hardware and  programming interface is a reason for this binding.

yes, the CMN-700 example wasn't a good one.

The cache node has no address space of its own because it is a cache
topology node, not an MMIO device. It describes the cache hierarchy
through properties such as cache-level and cache-size, and is referenced
by CPUs through next-level-cache phandles.

This node already existed in nord.dtsi before this series, without a
reg property:

     l2_0: l2-cache {
             compatible = "cache";
             cache-level = <2>;
             cache-unified;
     };

Therefore, the parent-child relationship here represents an association
between the cache and the MSC controlling it.


Based on the discussion, I see three possible DT representations:

(a) MSC as a child of the cache node (Rob's suggestion). The cache
     node has no reg property and uses ranges for address translation,
     while the MSC child holds the MMIO reg. However, this introduces
     a parent node without its own address space, as you pointed out.

(b) MSC as a separate MMIO device with a phandle referencing the cache.
     This keeps the cache topology and MMIO device roles separate, but
     differs from Rob's earlier suggestion.

(c) A single node combining the cache topology and MSC register
     interface, as I understand your preference.

All three approaches are technically possible, but (a) follows Rob's
explicit suggestion, while (c) appears to be the preferred alternative
in the current review.

I would prefer to settle on one representation rather than continue
changing the DT layout between revisions.

Rob, Krzysztof, could you please confirm which representation you would
prefer? I will follow the agreed approach in v7.

Thanks,
Yin


>>
> Best regards,
> Krzysztof

-- 
Thx and BRs,
Yin

