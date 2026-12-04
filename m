Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.202
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796401728;
	b=hPq5ABFPZtucbEfICO4YdX4ndLsw3GOTDpr3O7d6Thlmj9XGksDdUmx6lpPoVecI/cTP
	 doqZzDn/hsd9VM7DAKira3v5YEV9ssXiYqg/iUckKmC9GIeFMj3zBz27DmXFeaxYPsIQ0
	 PoDzWNkAPP69NYTk4pC3X9MP2Z+YJQ+43sp8990wM8tmzGOX5uaQgGpTFgpCrve6/c9TJ
	 lqRjeox0a6rdIVasBk5x404zA0cvnQASxgi99sqqxxt5Ls5I7cSPzsFSC1XY+hdskDII2
	 HjQxFJnyXz5y0kf6dPn+dy/zA+oFAex8pUr0jPngDYqAEOmnxH/vH+JD+yesS6rIwVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796401728;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
	b=qL7kzYUsFMDboPkAO9rbSJRDkuw1NkH02cLREyL3NXuaaLI5aP+hAkKLlP98s2x3pKR/
	 b73C/fvlZDRIJ7UINuQBHh5DPeSS5kD/8hoh8aemq8XMm+BwuD8m/gQuWlERsMXMLaWF/
	 BGLq/MrnKz8rZeWcYpzFTOo0IRrqFKVY9UkmJzI/GI1/8zWbI9l5A/fACr/6WmCTISmM8
	 0xkx0KROYt+Nqm5tXCSKmyRXg9ulLFRmPwZ8z7ynbd2tr+iWNyxle04Sro6LhwCmDB1jv
	 y4NouOlZuxTtTbzDQqSvaGtWktLJAtT12Wf9IlCQRwojH2R8FOlyvEDyS9PdPn+Mcjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T;
	arc=none smtp.remote-ip=74.125.231.202
Received: from mail-oi2-f10.google.com (mail-oi2-f10.google.com [74.125.231.202])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CE78606A33E
	for <devicetree@vger.kernel.org>; Fri,  4 Dec 2026 16:28:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CE78606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=JhgDve+T
Received: by mail-oi2-f10.google.com with SMTP id 5614622812f47-4b94bb43008so150976b6e.0
        for <devicetree@vger.kernel.org>; Fri, 04 Dec 2026 08:28:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796401726; x=1797006526; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=JhgDve+T09ZtXbiNsJ1gUe3fovf19CaXrOmElka46fxFpQnqNClX8hPsy5zQ+LeqFh
         GoqCgF3xvA6EK1PMZiPotsDJRXOlutT2AhlYrzejlrKhGjGEduGP6k34Jvbk2jB4rdGC
         mqX9sfMwI+fHFvaNtfNQ7+QScIMPR5mNFYHQ/GjsN5Qr1tqaLcyYpf57Q20yO/tb7SzQ
         /54tqn3Lp3YCg82pOSBgQnYdGDTD1U1ujCRsUkM3EPfAaHRsXVJ+s7uDNwbkR8DZDp8z
         M/nGcUFqYx6GVDW41gLr8lbWvMLJtItv1Peu/n9WAmv9MMnkVx6RlFQZ4N9uwH+lAPA3
         ERPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796401726; x=1797006526;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=onfyINBL+FoFVCJuPyqOYgi7pCTnoRLa6y7S4Y/hEaE=;
        b=jSglkgmKiE885Y8FO2HfmbRt7e349faLkqyEujzDpsQ5hw0AyWQAn1FQWWIq4D9axq
         AfqrGChi+dFO1A07cFmRwc4epzM1ZBXdLRAn4ewRiW7LHSCtPyfkRU/FvGHtPKt6E0CD
         7kx9xac+vyNHSnhXkHw83v3RJrhEb5Z2B550v7Jevv0mudXHFQ0tKvZrDNb7ZnruI/2a
         9hx4X2Ae5q71JhMOf7GL2ynACrLp0MH/XkszhIe/ZZ3gtKhUOa6vt0AVkOlLZv6+dDAg
         MKiD+78wAoOGmIYfj3EJFOmsVVSY/Rh9PhSFHSUvuyvg4nPb7QUQ32CtRPuQf/uRvi7f
         ++Yw==
X-Forwarded-Encrypted: i=1; AL+hErHro+oYUwJNFH+1GREvyvZM03GR9hKylr/LJHRe6vx0cE0Q0lhz+Zp1s7+nbPN+GSV343yAl0CLCzJS@vger.kernel.org
X-Gm-Message-State: APuU4Z9OdqXgnxVAa4nkganUQuT5zYtYyHEm8/iyRHE6IwXdVdMooqQw
	7BG3oVnVGE0NFAxHj+oM8lWpDPKZgP6y9zDwwF6QVO/2UvrkKw6u5vXW1RthllaKG8Q=
X-Gm-Gg: AZFdTZdjzcTzzlzo9wM795whfS9idrVnk4nqAF07LBrf9kTD22S0kyvtYpBlS1aJLiw
	TABSjrELTM5rvVRXrKiLme/Q/h11n68SyrivKbKiWP9gjpVSq+6BN0P/yigIB1Bcw6pToYTw9j6
	rz6Z2DIo96F6kdfpn/bIRcIuecomaEruuN+l8DaN491aZIP3qm022cORntK8IyMUBgzvBBSSeJg
	RjFmkpesbJQycioUcugnJJXhuZLXfVgavP+sap1Yps0e6l/Gg55s6f43HaQu8OtCtnbft0i0eZm
	bLhzIU6R+Hms+jqMaRpMc0h+kNcHkl1RNkCDZb8iHdk+CgMKPhdwttMDOf2nImT3Cud2M8G4wEO
	n9nxhPHNslfNUdfaxfJajKZ51Xr1Y29DaFZDHXnlz8D8EO7jRZNZnhNcI7Vs4wARD/EVuqWwc5o
	AuxtdqP25+fZhTbeask49N5GGX+ATs3LK7z9ZCMa1IgART2JawUUwRKLRu22D31P7uLfeKnEb4I
	b3+FomFPm0tDoniLw0v4l2UsZjm4RGbZP2EuxSjT8h+IQtD0mcqRkVESo30jHSwm/aqyeFM5U9D
	bEyxOSYbsCKCBMcRinNmx5Qt0ebNkro=
X-Received: by 2002:a05:6808:5396:b0:4e5:2f2e:45b4 with SMTP id 5614622812f47-57f20740688mr2514489b6e.21.1796401726082;
        Fri, 04 Dec 2026 08:28:46 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bea3f11csm1799336fac.4.2026.12.04.08.28.44
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 08:28:45 -0800 (PST)
Message-ID: <55bd0749-28ac-4dc8-8cd1-ccdc954001a7@riscstar.com>
Date: Fri, 4 Dec 2026 10:28:44 -0600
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
Subject: Re: [PATCH v4 1/4] dt-bindings: toshiba: introduce
 toshiba,tc9564-clock.yaml
To: Rob Herring <robh@kernel.org>
Cc: sboyd@kernel.org, bmasney+clk@redhat.com, jbrunet+clk@baylibre.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, p.zabel@pengutronix.de,
 andersson@kernel.org, konradybcio@kernel.org, abelvesa@kernel.org,
 arnd@arndb.de, gregkh@linuxfoundation.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 fabrice.gasnier@foss.st.com, alexandre.torgue@foss.st.com,
 marex@nabladev.com, changhuang.liang@starfivetech.com,
 linux-clk@vger.kernel.org, devicetree@vger.kernel.org,
 linux-arm-msm@vger.kernel.org, linux-kernel@vger.kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-2-elder@riscstar.com>
 <20261204131625.GA2353294-robh@kernel.org>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <20261204131625.GA2353294-robh@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/4/26 7:16 AM, Rob Herring wrote:
> On Tue, Dec 01, 2026 at 10:08:06AM -0600, Alex Elder wrote:
>> Define the binding for the clock and reset controller present in the
>> Toshiba TC9564 SoC.
>>
>> Reviewed-by: Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> Co-developed-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Daniel Thompson <daniel@riscstar.com>
>> Signed-off-by: Alex Elder <elder@riscstar.com>
>> ---
>> v4: - Reset IDs are now defined in a separate header file
>>      - Clock and reset ID symbols now have a "TC9564_" prefix.
>>      - A missing space in a guard #endif has been added
>>
>>   .../bindings/clock/toshiba,tc9564-clock.yaml  | 74 +++++++++++++++++++
>>   MAINTAINERS                                   | 15 ++++
>>   include/dt-bindings/clock/toshiba,tc9564.h    | 26 +++++++
>>   include/dt-bindings/reset/toshiba,tc9564.h    | 24 ++++++
>>   4 files changed, 139 insertions(+)
>>   create mode 100644 Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>>   create mode 100644 include/dt-bindings/clock/toshiba,tc9564.h
>>   create mode 100644 include/dt-bindings/reset/toshiba,tc9564.h
>>
>> diff --git a/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> new file mode 100644
>> index 0000000000000..0f55d18c61193
>> --- /dev/null
>> +++ b/Documentation/devicetree/bindings/clock/toshiba,tc9564-clock.yaml
>> @@ -0,0 +1,74 @@
>> +# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
>> +%YAML 1.2
>> +---
>> +$id: http://devicetree.org/schemas/clock/toshiba,tc9564-clock.yaml#
>> +$schema: http://devicetree.org/meta-schemas/core.yaml#
>> +
>> +title: Toshiba TC9564 Clock and Reset Controllers
>> +
>> +maintainers:
>> +  - Lorenzo Bianconi <lorenzo.bianconi@oss.qualcomm.com>
>> +  - Alex Elder <elder@kernel.org>
>> +  - Daniel Thompson <danielt@kernel.org>
>> +
>> +description:
> 
> Paragraphs need '>' modifier to be preserved.

I will add that.

> Reviewed-by: Rob Herring (Arm) <robh@kernel.org>

Thank you very much.

					-Alex
