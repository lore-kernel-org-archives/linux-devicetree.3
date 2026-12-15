Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797303494;
	b=w6yIJEV4DTD51+tTbLvA4gKEp6av2ONMQwvtxRpz3sPsb870U9Yzdshs1o63gk1ImbVq
	 XlBC/laA5CDNoGo9sdhApYPV2nOmxGGoYXGYg0FjlWJ+tvSuAsY6zfu+Gv2bpatD8WRbF
	 aRg50g0EbGrsTkczYkNs8a5z6SnDBTIgrjyOn0MjGqoHqet6oYkuuwUZw1myMOj4AT2tw
	 2oiFbj3QL0NTjWRJD/OywhD1P1q4gUckExfKLElaJoXY65UOrtkXyHAI5P60KZNYIOf17
	 WzaQNyPwzXaaiafG3yOWF1/S7S9jnvIczEZ2g7OhUeTj5uP/JAcCcslpZlyZENDNn/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797303494;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
	b=jx9nx2B2BWTyr653nDki9XWIgSO+5FwgS7fNtdaBgruxrNvH7PUYX/MmqaPZSE6njLbv
	 SEbmbkeajyETvE9z3xOGM8qDbiU1u/t14K9dUzzJLYBCjD4qdyDDARZBBvrUNF1x67ZVR
	 8Gi+eyCuoJ69jNuwGhR0myqAEsPMnsKFqFWu4Dr+g8fSGlvWsI5E8CYAXYtXSou42zRbh
	 JX9ASAjhH4qLh31C49DY52G97grMiFPe+ta2OlY4hjxDoEaWxmcJUN5RzOCx0Qj7R6VwN
	 MN/PW0wfOxFy8PALwA3nef5gJk2It3w1br1TNTEzfcW417wioh8ZxUbxdN3C0nbfZxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSP0w0gy;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D96F9606A32C
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D96F9606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Ta8ubXcg;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=aSP0w0gy
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BEN6P72732625
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:58:13 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=; b=Ta8ubXcgvvJTdj6Z
	4riaWf/SJW1McCGjNAn8ECsMJW9AzrOTZLrkOuFiLgeecw0BCOYxUqPiboOuhDkj
	ckAN2b3/9BfNV41PepZNImcJg44/QxAbF+awDeOAOiSo5JBjTqLfePtmVcarIyzA
	emSELK3dl9CmGzx9MvTtmuGKxoVFF42GlYNsLmXfIbr7YvznGDwsI2D3YTxSljuF
	0GBpYB/ZmTHj1hlt4+kzcCnHMgW6LLD1sXyN7c/WlITCBp0QO6D2h4hVxRgN286U
	8TGyJtDnkuprUK8qPzOAALVUvlSSEkd6f/npBzhPOy90OBC3/0cu6eSkq48zog0h
	w9rRNA==
Received: from mail-pg1-f198.google.com (mail-pg1-f198.google.com [209.85.215.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jjf1kughw-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <devicetree@vger.kernel.org>; Tue, 15 Dec 2026 02:58:12 +0000 (GMT)
Received: by mail-pg1-f198.google.com with SMTP id 41be03b00d2f7-ce1a8390db8so575402a12.0
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:58:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797303492; x=1797908292; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=aSP0w0gyzF0rIA/0YS7xw6Ih73JAPo/LoH2I8OwwqxX5zZnhm8GTjZULNGjf9LrmfM
         jnuz/GQ6DiBCqE3G4uUyZou9/yj1zAdXLZtiWCDm223LwkXE51+6qc+w44muL/MlSy8L
         LIgx0DfvbAsg1jEfS9aQ9r2ZG4lzCIA+hCM7MzzOelJNHsjG3luT0OhPyq/6rakF03pv
         lNSPEdvlqlEoDbwVqCdY+GquazvHpH1BA7TDO8Y8zkpAzUjXYwjsiLqmTmV9tS3UHb1h
         KnPVSnu6ibeSDsFu0VoXLMNpNBIsUCcUT1Di0e5i8RRw+kx+g1QqfCDg2P1QGZA320UM
         nDHg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797303492; x=1797908292;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u2hFMmH4EiDJcQN9a1kiHRke7YyE7mpYJlwPsb08Lcs=;
        b=Mtii+jB7hhSeq8qsfdG779f6EE2I7sdf/KKw6IJBUW1qcDtGbjxc3FmUbz+jKTjOQf
         n6qDcoCk8t678JtYYaFYwKYb9a2aZehSWO5QuYwGEQP4lJEoGzwE6sFS4h9/X+iRbw7G
         dGGzZZHkf5nABLEPVtteJJb+aujErChmScXqf2qrPNYY+LEonZAP2SsuPdrUfb3lHMTh
         XBH6BSCtmbj8majkQqdRltEWjeZgxedBLZ7tnWuFAAA8fkMQX6GFDexSWA/iWe9cOwxx
         U82tUda3j0O0kykatg+B5h7MrVFRx8j/QAvcAtq4u5+9oE+XgZPLyqWwM9X6Tjf22yWm
         9DyQ==
X-Forwarded-Encrypted: i=1; AL+hErHSwQeZVIxGkdzP8u1TW7opLgbXcpH5baZk12IIbMtIOXx/Liw88+So8Fo1Q5tLy5crjqV5p1Z81tl1@vger.kernel.org
X-Gm-Message-State: APuU4Z8FZRMruGwX20OqmCZU+bsEmmwau/iKNozCc/Y1Y40cNtPeKvLl
	AUB5433A7Typ2R/ZukhGdEhxV/BLLwCJv5kSyGTGIct0yzOFqOzpYyZK9HlZGYYW/svARvbnidW
	2zSBMHPQPf90q3PnpX2qBoJ5YmZxmosBQYx6CVdhQXACJorUlsVDx+eIutoy3k8Sl
X-Gm-Gg: AZFdTZdaf5sYfxmsoNBr+6JXyaGh+/feyqxhp+YztQYTvdCAr4C9DRReDkXpW/zSc5x
	SUUfibh1NE6uM/owG5hcu8Vk+5FIOy2mrzt64a4UW+R2FYewH3QaOMZ3olRJr7afXLskVuw4qn3
	Hqh4mtZgYMsJf2Y1uDjj4IoDXjjrQfS8hYLMVFxOF9aVNJLgG+2vu0RRy4OERKSSzE/0fdwn46R
	DdoBk1UsebsK5jW75EM14MbJfE1gEE7eIXUzd/Iwm9ZrBxcRbhinUJc4hxPkw+4FS62C1bDRKiY
	6dHp/u0dQWxEqpDQiz99EPfQVysiWONd5L+R1LhBrO0gyCemD44LX6NfiPmaRtj/V/LXyV/h63j
	EmFSZV1wRsbbtaFrQdOAaHL9q+qm+cCoPrf+naWT89Z+pZJcfmlw6Qy0tvCrnwkpSKfgq+IyMcL
	8HR7eR63Bj6Z1GD7RxvFbMupA=
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676545637.44.1797303491178;
        Mon, 14 Dec 2026 18:58:11 -0800 (PST)
X-Received: by 2002:a05:6a21:1b8a:b0:3fa:5301:d6d with SMTP id adf61e73a8af0-426e5e2e465mr676499637.44.1797303490610;
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Received: from [10.133.33.69] (tpe-colo-wan-fw-bordernet.qualcomm.com. [103.229.16.4])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce3c83c89c7sm117339a12.3.2026.12.14.18.58.02
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 18:58:10 -0800 (PST)
Message-ID: <953e5312-6003-4a55-8e7a-17619e989299@oss.qualcomm.com>
Date: Tue, 15 Dec 2026 10:58:01 +0800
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
Subject: Re: [PATCH v5 3/7] dt-bindings: arm: Add MPAM MSC binding
To: James Morse <james.morse@arm.com>, Rob Herring <robh@kernel.org>,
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
        Konrad Dybcio <konradybcio@kernel.org>, Gavin Shan <gshan@redhat.com>
Cc: Yin Li <yin.li@oss.qualcomm.com>, Andre Przywara
 <andre.przywara@arm.com>,
        Drew Fustini <fustini@kernel.org>,
        =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
        Shaopeng Tan <tan.shaopeng@jp.fujitsu.com>,
        trilok.soni@oss.qualcomm.com, aiqun.yu@oss.qualcomm.com,
        ganapatrao.kulkarni@oss.qualcomm.com,
        Srivathsa L Rao <srivathsa.rao@oss.qualcomm.com>,
        Huang Yiwei <huang.yiwei@oss.qualcomm.com>,
        linux-arm-kernel@lists.infradead.org, linux-arm-msm@vger.kernel.org,
        linux-kernel@vger.kernel.org, driver-core@lists.linux.dev,
        devicetree@vger.kernel.org, Ping Li <leeonion.muyu@gmail.com>,
        stable@vger.kernel.org, kernel test robot <lkp@intel.com>,
        Jinjie Ruan <ruanjinjie@huawei.com>
References: <20261109-mpam-resctrl-dt-knp-support-v5-0-150335a79381@oss.qualcomm.com>
 <20261109-mpam-resctrl-dt-knp-support-v5-3-150335a79381@oss.qualcomm.com>
 <sashiko-outbox-204830@kernel.org>
Content-Language: en-US
From: Yin Li <yin.li@oss.qualcomm.com>
In-Reply-To: <sashiko-outbox-204830@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfXxCi8iERHvWGo
 IyUsrYoeV9+9JpfsGkiwh+gB+AHvHivcj83ZYFFyx1clPi8xm/U+NdiWBxRaUny6YCi2mlZoEzT
 4K/l+EoeHhHimzYOePcDbV4GYa2gUwJXHELO0L4nrhPxeUxmnF1+CeWKug97UkF3Q+GjlCaMEhd
 F/7YnL6lt+X2WoK5pmtQ2vblgd2cTJsPLktLLjSm3c2f284eI7jFs8Izkl9BWsDBYu9VK+OL5ie
 kfiZr50HnL9CAPKdrzqFzmw+nUzsiA//pIJIIFKL9HfZyoNtETR4b4zuiRzUgaq0ciyaPnAqUFH
 MDnoivQNKaYgW7r69+2dxlF3AWQLPVwRcKN33Up3x8cCu6UhYD9PUIgXsXDiBiwArx8p749hQ8Q
 oBhoMEh1Xwotc0dDS4F9z1wIUd7yThlJ/oIzyoGaqqK/1xxZ726L/XqeyEE6b3zgfaPQ5MHExgA
 Uo/KUk76Yxxg1S6gqHA==
X-Authority-Analysis: v=2.4 cv=VpS2kO2n c=1 sm=1 tr=0 ts=6b20acc4 cx=c_pps
 a=Qgeoaf8Lrialg5Z894R3/Q==:117 a=nuhDOHQX5FNHPW3J6Bj6AA==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22
 a=VwQbUJbxAAAA:8 a=WCqZPDOcVxPz0aitJ0wA:9 a=QEXdDO2ut3YA:10
 a=x9snwWr2DeNwDh03kgHS:22
X-Proofpoint-GUID: fEXDSsbu9jwaqh02eujrlvGWu3hl9RzI
X-Proofpoint-ORIG-GUID: fEXDSsbu9jwaqh02eujrlvGWu3hl9RzI
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjE1MDAxMSBTYWx0ZWRfX3Bt3XpqQZstr
 jyc/sPqahmA//Yo9RMnrqIy9mhFiKgerZv0yQUoigo2V69tVFYxYnv1hNdDGIPFeKE4XOS3VXYo
 HvQN7qJHNFxlIu0wcqWVyZr9MLaQspY=
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-14_06,2026-12-14_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 spamscore=0 impostorscore=0 malwarescore=0 bulkscore=0
 phishscore=0 adultscore=0 lowpriorityscore=0 clxscore=1015 priorityscore=1501
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612150011



On 11/9/2026 6:38 PM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 3 potential
> issues to consider:
> - [Low] dt-bindings: arm: arm,mpam-msc: 4-cell reg on 1-cell bus in
>    example
> - [Low] dt-bindings: arm: arm,mpam-msc: missing top-level required
>    property list
> - [Low] dt-bindings: arm: arm,mpam-msc: property order and unused labels
>    in example
> --
> 

The v6 addresses all points:

- Add a top-level required list for compatible and reg, since the
   driver needs the MMIO resource at probe time.
- Change the cache controller's reg to <0x30000000 0x2000> to match
   the example bus's one address cell and one size cell.
- Move reg and ranges immediately after compatible and remove the
   unused L3 and ddr_msc labels.

Thanks,
Yin

> commit fcdcd9b567c42204dbc32cc6d1155a3dddba1926
> Author: Rob Herring <robh@kernel.org>
> 
> dt-bindings: arm: Add MPAM MSC binding
> 
> This commit adds the Devicetree binding schema for Arm Memory System
> Resource Partitioning and Monitoring (MPAM) Memory System Component (MSC)
> nodes.
> 
>> diff --git a/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> new file mode 100644
>> index 0000000000000..b52599b47a1cd
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/arm/arm,mpam-msc.yaml
>> @@ -0,0 +1,62 @@
> [ ... ]
>> +properties:
>> +  compatible:
>> +    oneOf:
>> +      - const: arm,mpam-msc                   # Further details are discoverable
>> +      - items:
>> +          - const: arm,mpam-memory-controller-msc
>> +          - const: arm,mpam-msc
>> +
>> +  reg:
>> +    maxItems: 1
>> +    description: A memory region containing registers as defined in the MPAM
>> +      specification.
>> +
>> +  arm,not-ready-us:
>> +    description: The maximum time in microseconds for monitoring data to be
>> +      accurate after a settings change. For more information, see the
>> +      Not-Ready (NRDY) bit description in the MPAM specification.
>> +
>> +additionalProperties: false
> 
> [Severity: Low]
> Should this schema include a required section listing compatible and reg?
> do_mpam_msc_drv_probe() unconditionally maps MMIO resource 0 when probing
> DT MSC nodes, so nodes omitting reg will pass dtbs_check and then fail to
> probe at runtime.
> 
>> +
>> +examples:
>> +  - |
>> +    L3: cache-controller@30000000 {
>> +        compatible = "foo,a-l3-cache", "cache";
>> +        cache-level = <3>;
>> +        cache-unified;
>> +        reg = <0x0 0x30000000 0x0 0x2000>;
>> +        ranges = <0x0 0x30000000 0x2000>;
>> +        #address-cells = <1>;
>> +        #size-cells = <1>;
> 
> [Severity: Low]
> Should reg in cache-controller@30000000 be <0x30000000 0x2000>?  The
> default example bus uses #address-cells = <1> and #size-cells = <1> (as
> used by ranges here and by msc@40000000 below), so a 4-cell reg is parsed
> as two regions starting at 0x0 and triggers a dtc simple_bus_reg unit
> address mismatch warning during dt_binding_check.
> 
>> +
>> +        msc@0 {
>> +            compatible = "arm,mpam-msc";
>> +            reg = <0x0 0x2000>;
>> +            arm,not-ready-us = <1>;
>> +            /* CPU affinity implied by parent cache node  */
>> +        };
>> +    };
>> +
>> +    ddr_msc: msc@40000000 {
>> +        compatible = "arm,mpam-memory-controller-msc", "arm,mpam-msc";
>> +        reg = <0x40000000 0x1000>;
>> +        arm,not-ready-us = <10>;
>> +    };
> 
> [Severity: Low]
> This isn't a bug, but scripts/dtc/dt-check-style reports two style issues
> in this example: in cache-controller@30000000, reg and ranges should come
> immediately after compatible before cache-level and cache-unified, and the
> unused labels L3 and ddr_msc should be dropped.
> 

-- 
Thx and BRs,
Yin

