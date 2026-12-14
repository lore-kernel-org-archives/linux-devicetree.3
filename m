Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.100
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797272853;
	b=0osL+fyiFgbWGxI/+9cJiIy6UpqV+Iq3SUoUKDk6S+TEn7KpquqYQCRj9AFXDR/NXTvy
	 MzhkIwVk6iJHKvlgYSDonSszoENGLVd24yZkPsjnUXThhLGY0fbjGKts88jqZJYYH8Tbv
	 G+7W5tX8LmjfH2hASSaEVZnDKOaO2opTTVgTQg7OvKZiadLRjEwpm+01cnMAR0DHRTPzp
	 bb/tSPTr5uKhZr6Iy6G+V8qnm4PHyksaSheLNLF7VF9wJ8cYCVROLowba6TtRQQHxgOl+
	 PdyvUwFqbxnXzM0dB2unmVn5/7vPl4q3YeOyMIUC/l5lr8BZ4zidZUjY531IgXKIGrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797272853;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:X-Relaying-Domain:
	 X-CFilter-Loop:Received:DKIM-Signature:X-Forwarded-Encrypted:
	 X-Received:X-Received:Received:Message-ID:Date:MIME-Version:
	 User-Agent:Subject:To:Cc:References:Content-Language:From:Autocrypt:
	 In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-DetectorID-Processed;
	bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
	b=vJ8Xx2toUGjIOtUfih00h0Q3NHtSRGbBZA0sbDlTklzMLAeYfckHWVMEkD2gWiZ6gtOP
	 UmrUQR1LlKoGheXCUfksPPSDh7JLw9yqTypiwFvJoZpZIy5180I2yAi5RADk38Si0On51
	 h8RdEtofBeNRYKAUpDOY4RCXUxtejdOwPzA5lOlheusbC1Dh+ZgUKS0OLEixxQBJk8GQE
	 VQwJHvBmayaoUwTJ1+DInlrjicTxt0tNE2KK5uop5SKwfkbdexN9SnD5rB/LmzunVL7Xw
	 mUFizCL1KQ8tbVbbKlTZsAveaDs8kZDULFoI5F0U0/Fv1zpoFA/PqaWO4EByVpTXIMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=broadcom.com;
	spf=fail smtp.mailfrom=broadcom.com;
	dkim=pass header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h;
	arc=none smtp.remote-ip=209.85.222.100
Received: from mail-ua1-f100.google.com (mail-ua1-f100.google.com [209.85.222.100])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D490F606A31D
	for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 18:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D490F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=broadcom.com
Authentication-Results: smtp.subspace.kernel.org; spf=fail smtp.mailfrom=broadcom.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=broadcom.com header.i=@broadcom.com header.a=rsa-sha256 header.s=google header.b=WuBqoX4h
Received: by mail-ua1-f100.google.com with SMTP id a1e0cc1a2514c-99e740a7131so1498996241.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:27:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797272852; x=1797877652;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:dkim-signature:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=C6jEAbIggHnHDT9eLekwKDVjaHLY9AP0ZkzyBKW2UXYq6WTgRnwRkAH1wlAXUwGUqb
         06Jvt73CtSkNKnRiFVnlETZJlXVJFeb9nXxi1LKvd9c+ucMKaNPfAuBLAD/zS/wrhLtJ
         usn6UD+hIWHA8I93tK1jEGrXZvJkH6r+tc3Mv+J9XABqQMwOxnmPm4SnfV5kp2+SILDd
         c0zGZbMzNML8F7NYhItravNiEjawij7HDvPEpMnUATIwgDy7A8K0Ahev3v6Yk1uSMvMk
         4IsGRi0MyL4CbFoo2sCfvt2WqB+VSJRuj4m5nd92yUJ/aZAJNnXC6GCzqGeL4Cqd5CYd
         RKQg==
X-Forwarded-Encrypted: i=1; AL+hErHfuwMFwQBHVG09hOBtePTGK/OGt4YTutUl1qo84v4GCbe1gVBORPlKOSLy05lwD312MBfZxLrVycvq@vger.kernel.org
X-Gm-Message-State: AB4q+uH1kcMnp3uPkCP8HYdzLd4Wouj9ZX6oBWi9iXHINDK6IiieRgLs
	tJ18aeldBRUPKDhvm4YooCmX/n2D6WOvueFAIbszdR532U34Nmvs0+vrp8oEEoRPh46zXeWFXph
	Jko+Fju1Civ4uA3IaKsd+htwI79OoWRDocNj4LNDNW9Z5QQACpyWGY6eecED+g8vTpKPYDxdfNp
	JBn1V/MGSq+xyTwotgStZw9a1K1uGe5sUESbqiLYu4cSWGswPIu3RO/0Hf5JFFzB3Y5DduXlc+P
	rOThUXcfnQ9m4ZdCjvB1Q==
X-Gm-Gg: AZFdTZdVdmPB9HdIY2W6xB4U9Y/Y8EB4DwIpguNl7CovRUx1Q2Qd6yhdUf6Khm7W+gL
	fwgYuJJHMuStGTbittW2qHppJAG26Cy1A4NU5WJBZauz5V9mFDrR94Z2ChdXOIRWvWYO5xsbRfa
	3LsmcLANt8HtVXZcxYsmld1c+ESFMlEB2YBVbgVYGM+Miy66JJTilZo0C0Phmlf/cGCHKFU8cTn
	SegRPnYwSQIAAnz5NSsyly1MYoClLPMmgmebQJFyMeqBiusLBsgseJNvErTx4iGv1KTSDHGO+1x
	25cB4HTYYlMFSiy5a6RPpgCiSqP4HaPBbXIkO4CUBo0VFZ9dpylEV9f14L2/ZVP5jHh1AK2ynFE
	LVAA1c7d0c0zFCEi9DwkVS+aeotZLKYqb6hhz3Ej4Km8RFnoutUgWcTVLh5HT0+mv
X-Received: by 2002:a05:6102:38ca:b0:7db:8181:f6d6 with SMTP id ada2fe7eead31-7db8e204f8amr4034660137.35.1797272851804;
        Mon, 14 Dec 2026 10:27:31 -0800 (PST)
Received: from smtp-us-east1-p01-i01-si01.dlp.protect.broadcom.com ([144.49.247.127])
        by smtp-relay.gmail.com with ESMTPS id a1e0cc1a2514c-9a147964b30sm426471241.20.2026.12.14.10.27.31
        for <devicetree@vger.kernel.org>
        (version=TLS1_2 cipher=ECDHE-ECDSA-AES128-GCM-SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:31 -0800 (PST)
X-Relaying-Domain: broadcom.com
X-CFilter-Loop: Reflected
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce1b324c797so928971a12.2
        for <devicetree@vger.kernel.org>; Mon, 14 Dec 2026 10:27:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=broadcom.com; s=google; t=1797272850; x=1797877650; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:autocrypt:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=33UfEeWFkOSSuLYvrulEiL08ZXTyJAMtcE9JpUR7wKQ=;
        b=WuBqoX4h5u48YDJs0fXuB4Zb96NoVgd4VQLEtYm5inP2+Sv/YF+g1su2gEayc7OL+h
         1FZRlSHhTfhzsinff314ndIl8j3fUsryvEvmkeIKSoJSNPzgwPjP44WMhG7SZT+kVmV9
         37CARLFLq3ATc8qClwAong5XkmEvftpaWXk2g=
X-Forwarded-Encrypted: i=1; AL+hErH+g+i5lW4GIyVA1yMd+6PfrzAYrbFH7fTYk2DKkapfOjo2x+IxFp3nWt6AnGRE0D90PxaKk7CXWtKH@vger.kernel.org
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358444637.24.1797272850435;
        Mon, 14 Dec 2026 10:27:30 -0800 (PST)
X-Received: by 2002:a05:6a20:2445:b0:3d3:ae1f:d7f8 with SMTP id adf61e73a8af0-42340b2b7cfmr6358423637.24.1797272849954;
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Received: from [10.67.48.245] ([192.19.223.252])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1bbbcd907sm4336407a12.9.2026.12.14.10.27.28
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 14 Dec 2026 10:27:29 -0800 (PST)
Message-ID: <2941b630-2514-4453-9d0f-a742a97c426f@broadcom.com>
Date: Mon, 14 Dec 2026 10:27:26 -0800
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
Subject: Re: [PATCH v19 0/3] perf: Add Raspberry Pi AXI PMU driver
To: Ian Rogers <irogers@google.com>, Will Deacon <will@kernel.org>,
 Mark Rutland <mark.rutland@arm.com>
Cc: Dom Cobley <popcornmix@gmail.com>,
 Uwe Kleine-Koenig <u.kleine-koenig@baylibre.com>,
 Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
 Jonathan Corbet <corbet@lwn.net>, Krzysztof Kozlowski <krzk+dt@kernel.org>,
 bcm-kernel-feedback-list@broadcom.com, Shuah Khan
 <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>,
 devicetree@vger.kernel.org, linux-perf-users@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-rpi-kernel@lists.infradead.org,
 linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261109080126.417161-1-irogers@google.com>
 <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Language: en-US, fr-FR
From: Florian Fainelli <florian.fainelli@broadcom.com>
Autocrypt: addr=florian.fainelli@broadcom.com; keydata=
 xsBNBFPAG8ABCAC3EO02urEwipgbUNJ1r6oI2Vr/+uE389lSEShN2PmL3MVnzhViSAtrYxeT
 M0Txqn1tOWoIc4QUl6Ggqf5KP6FoRkCrgMMTnUAINsINYXK+3OLe7HjP10h2jDRX4Ajs4Ghs
 JrZOBru6rH0YrgAhr6O5gG7NE1jhly+EsOa2MpwOiXO4DE/YKZGuVe6Bh87WqmILs9KvnNrQ
 PcycQnYKTVpqE95d4M824M5cuRB6D1GrYovCsjA9uxo22kPdOoQRAu5gBBn3AdtALFyQj9DQ
 KQuc39/i/Kt6XLZ/RsBc6qLs+p+JnEuPJngTSfWvzGjpx0nkwCMi4yBb+xk7Hki4kEslABEB
 AAHNMEZsb3JpYW4gRmFpbmVsbGkgPGZsb3JpYW4uZmFpbmVsbGlAYnJvYWRjb20uY29tPsLB
 IQQQAQgAywUCZWl41AUJI+Jo+hcKAAG/SMv+fS3xUQWa0NryPuoRGjsA3SAUAAAAAAAWAAFr
 ZXktdXNhZ2UtbWFza0BwZ3AuY29tjDAUgAAAAAAgAAdwcmVmZXJyZWQtZW1haWwtZW5jb2Rp
 bmdAcGdwLmNvbXBncG1pbWUICwkIBwMCAQoFF4AAAAAZGGxkYXA6Ly9rZXlzLmJyb2FkY29t
 Lm5ldAUbAwAAAAMWAgEFHgEAAAAEFQgJChYhBNXZKpfnkVze1+R8aIExtcQpvGagAAoJEIEx
 tcQpvGagWPEH/2l0DNr9QkTwJUxOoP9wgHfmVhqc0ZlDsBFv91I3BbhGKI5UATbipKNqG13Z
 TsBrJHcrnCqnTRS+8n9/myOF0ng2A4YT0EJnayzHugXm+hrkO5O9UEPJ8a+0553VqyoFhHqA
 zjxj8fUu1px5cbb4R9G4UAySqyeLLeqnYLCKb4+GklGSBGsLMYvLmIDNYlkhMdnnzsSUAS61
 WJYW6jjnzMwuKJ0ZHv7xZvSHyhIsFRiYiEs44kiYjbUUMcXor/uLEuTIazGrE3MahuGdjpT2
 IOjoMiTsbMc0yfhHp6G/2E769oDXMVxCCbMVpA+LUtVIQEA+8Zr6mX0Yk4nDS7OiBlvOwE0E
 U8AbwQEIAKxr71oqe+0+MYCc7WafWEcpQHFUwvYLcdBoOnmJPxDwDRpvU5LhqSPvk/yJdh9k
 4xUDQu3rm1qIW2I9Puk5n/Jz/lZsqGw8T13DKyu8eMcvaA/irm9lX9El27DPHy/0qsxmxVmU
 pu9y9S+BmaMb2CM9IuyxMWEl9ruWFS2jAWh/R8CrdnL6+zLk60R7XGzmSJqF09vYNlJ6Bdbs
 MWDXkYWWP5Ub1ZJGNJQ4qT7g8IN0qXxzLQsmz6tbgLMEHYBGx80bBF8AkdThd6SLhreCN7Uh
 IR/5NXGqotAZao2xlDpJLuOMQtoH9WVNuuxQQZHVd8if+yp6yRJ5DAmIUt5CCPcAEQEAAcLB
 gQQYAQIBKwUCU8AbwgUbDAAAAMBdIAQZAQgABgUCU8AbwQAKCRCTYAaomC8PVQ0VCACWk3n+
 obFABEp5Rg6Qvspi9kWXcwCcfZV41OIYWhXMoc57ssjCand5noZi8bKg0bxw4qsg+9cNgZ3P
 N/DFWcNKcAT3Z2/4fTnJqdJS//YcEhlr8uGs+ZWFcqAPbteFCM4dGDRruo69IrHfyyQGx16s
 CcFlrN8vD066RKevFepb/ml7eYEdN5SRALyEdQMKeCSf3mectdoECEqdF/MWpfWIYQ1hEfdm
 C2Kztm+h3Nkt9ZQLqc3wsPJZmbD9T0c9Rphfypgw/SfTf2/CHoYVkKqwUIzI59itl5Lze+R5
 wDByhWHx2Ud2R7SudmT9XK1e0x7W7a5z11Q6vrzuED5nQvkhAAoJEIExtcQpvGagugcIAJd5
 EYe6KM6Y6RvI6TvHp+QgbU5dxvjqSiSvam0Ms3QrLidCtantcGT2Wz/2PlbZqkoJxMQc40rb
 fXa4xQSvJYj0GWpadrDJUvUu3LEsunDCxdWrmbmwGRKqZraV2oG7YEddmDqOe0Xm/NxeSobc
 MIlnaE6V0U8f5zNHB7Y46yJjjYT/Ds1TJo3pvwevDWPvv6rdBeV07D9s43frUS6xYd1uFxHC
 7dZYWJjZmyUf5evr1W1gCgwLXG0PEi9n3qmz1lelQ8lSocmvxBKtMbX/OKhAfuP/iIwnTsww
 95A2SaPiQZA51NywV8OFgsN0ITl2PlZ4Tp9hHERDe6nQCsNI/Us=
In-Reply-To: <CAP-5=fU8BcGXVUW3J-t+XSR8Yes9TOSopgxiHwnxQKABQgeH6A@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-DetectorID-Processed: b00c1d49-9d2e-4205-b15f-d015386d3d5e

Hi Ian,

On 12/13/26 17:38, Ian Rogers wrote:
> On Mon, Nov 9, 2026 at 12:01 AM Ian Rogers <irogers@google.com> wrote:
>>
>> Motivation & Background
>> =======================
>> Currently, Linux lacks a standard perf-API compatible driver for the
>> Broadcom AXI bus-watcher performance monitor blocks on Raspberry Pi
>> platforms (BCM2835, BCM2711, and BCM2712). Prior out-of-tree vendor
>> solutions relied on custom debugfs nodes and ad-hoc kthreads, preventing
>> integration with standard Linux perf tooling (`perf stat`, `perf list`,
>> etc.).
> 
> Hi,
> 
> Friendly ping on this v19 series after five weeks:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-1-irogers@google.com/
> 
> Current status:
> - Patch 1 (dt-bindings) has Rob Herring's Reviewed-by.
> - All three patches passed Sashiko review with no issues.
> - Dom Cobley tested v19 across BCM2837 (Pi 3B+), BCM2711 (Pi 4),
>    BCM2712 C0 (Pi 5), and BCM2712 D0 (Pi 500) on the Raspberry Pi PR,
>    and another contributor independently reproduced the v18 multiplexing
>    timer starvation on BCM2712 D0 and verified the v19 fix restores the
>    100 ms polling cadence:
>    https://github.com/raspberrypi/linux/pull/7671
> 
> One note: looking at the list archives, Patch 2/3 (145 KB) did not make
> it through linux-arm-kernel (likely due to lists.infradead.org's 100 KB
> message limit), though it is archived on linux-perf-users/devicetree:
> https://lore.kernel.org/linux-perf-users/20261109080126.417161-3-irogers@google.com/

I am intending to give this a try on the Pi 4 and will let you know how 
it goes. Would appreciate if you could also submit the DTS patches at 
some point?
-- 
Florian
