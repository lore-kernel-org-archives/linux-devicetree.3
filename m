Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798902819;
	b=0SRj1/APsAM+tOA67fwbZb07kdzHsv8W+u+QfJT9tkU66+XZe5XeY3NyHQ7eFWCwVzsy
	 hnHljxDXcGSaJ6lKIQNQ92DvzNt//M7Ts7NFbYCLCj2GVKS1fCQGjhbtGRdm5ZlP26HVi
	 WSjKt44a4PtJ9kCvA7O24+cjmIX46CQyhpJRhIZn8LJl73oN0sYTW5ffuNG6ymjU3KU/J
	 LF8EuixZbhZsQK4EjR0m+VbgghYULQ51DllDnvWpIvhtneEoaksMv64COIRCLZWK0wmFA
	 8Wwb7fe7Na2ysIUojiogzd8z7fFwY2oBcAtDQNCeRWwCAaEYlayyGkETaMyLxMkESZQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798902819;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=M44gMnfwa5BcmssP/8/re/jCipdtb7rhtYWbGge+8bk=;
	b=aW6gWwCImphmoYIq2fWRUFXQ5JLxXNtIji3p+0xYuahoRdunXto1olIvLa7nGblCmqSw
	 CMv+vgYlqH5GWk5/I2ZWWWZoz06Jnh8ZALYTyfdhrW7hc7lV/rlG/bkgruBM9gnbmzJsq
	 VViGNhOax6ahCJ8qnXIdZprTn/LlNX8VCuTcGRkFPG3nUVkQ8ok/uf3r/7jDRu6JD3wcf
	 S72Xtq1v5ntlbKn6+Vq7M4oti3ilxQInY0iawOdrnvjPZC8r6CPToxEjGW9jRJpAz/deC
	 QzvMbjPWe/wNn0Y3GHpBW+ZhWztnyZy5wAm3XH6XsKnOot8gnLMCUfUcQ5g+sICJkMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRG33Yjo;
	arc=none smtp.remote-ip=74.125.82.181
Received: from mail-dy1-f181.google.com (mail-dy1-f181.google.com [74.125.82.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EA9FB606A31F
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 15:13:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EA9FB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=qRG33Yjo
Received: by mail-dy1-f181.google.com with SMTP id 5a478bee46e88-38aa699ce1cso16181677eec.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 07:13:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798902818; x=1799507618; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=M44gMnfwa5BcmssP/8/re/jCipdtb7rhtYWbGge+8bk=;
        b=qRG33YjoKWVkkWNBx0wX+5ALMGU5Ryik5EC5nfp8BlKKiSb2H23tqg5/ELt2RIqTei
         Q1T/Ebm0F1IjD/vvXAfxs/T672/jvp9pUpe5WexXsyowitVHFhT4VSlW/PjWYFVoBx/a
         JtXHcVvE9LTl+jmxESfiGye4bH/cPo64SXSsEowiL7/5ctg/VD4kaoQmw+PpXluTqDVP
         QtmqJ4M9eTXLxGVa6AamI4OtE4nBOL6YnTnCjc4MFB/TKfqcJjNipBNQIKAiK7BO6o6B
         jXNtknPj2bfatP9i75UWDguP6vbueU/WDISW1xm2QzWJkLHGyKc73hNr5ihPc2UI1Gf8
         4//w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798902818; x=1799507618;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=M44gMnfwa5BcmssP/8/re/jCipdtb7rhtYWbGge+8bk=;
        b=ooOH/Tn8HsvmrPVJHemjbz3LGNBiOOwxJAL7MzzOnChGd0Q0p+ehg23gonrr53lb0e
         Pw7O0fmXFyOE0uCYTMPOlcwKDalFai+Vs+Rsnj/Z0zFJZ+NWyvhbfwuXs91g4U/UMVa1
         20zMYuY/51PgrXx/3jZ26VtFeJaIY3X0DHqie0f6YHRJJcc2tqLZzVIfNcI4ZbyDBdPw
         TCc4WL1iAeTbnlnV+rg+sehOelVeNGGXRcCAUF6euP/lc7O9WbyQv26+aX6arL5M2q/u
         JA5KO+2+oOY69i2mZZ+WMGW2gYeW+Xzd1iDpwD/RJw31brNCBXC/yHJlqIWpa78nFTcb
         AOZg==
X-Forwarded-Encrypted: i=1; AL+hErGBN4Ik0yeb7Fsa66dufLuP9LNwy53RD2POhd75EDlLqGb8W6Kbi6Nwbbit1rsNQY8pszX8pwt7eQw/@vger.kernel.org
X-Gm-Message-State: AB4q+uFx0p+SqFyRS6x/xsED6nAMdvg2y53OrzolfOCnE0S8DXL+L9wt
	Az8C3XwDcobgtpBqpnVqq4+DTdtLavROoL1jC+FORTfsdCZkg8rVD9/1qEw49xGhTEQ=
X-Gm-Gg: AZFdTZd7R8V80yL2Lb47I7BjLS2p8S6WMK+vE6Bwws2hgE9nIqXVRLbwtnRmA4Jq82b
	eLQ26QYmhFTUIzMaSya0NNPO/+PE93haxJzIqmCzGJCgOIzvbik7/gnpUYcIYw7LGu1SF0/Z7++
	pi+2ucP1Y14ees8Q2cvs/nRv06BScGZoVj/ELlvEE94BO+utWVFEcZLTaxA2cZcQLeby4eIqech
	1dNiaI/u4sY7JCMcHDYDi1MNyWQV0gJIW02hDhF4BLM7yX8Af/4xq8EG+JTYz8SXsKpwuRXjU5n
	Kgbc5RZHkdb/Hpz44kGe6afNmAHChlS90yaADrMvR7ni/w26KLTbTdIG56l8lzTDxr7Os2HEzJ6
	a7a6MCIIlojLTRegT30mkml5xG5xT+qHFyA0f8/wEN/4R4AuAtw068kla+2zdrLRU6SbLye2frt
	F9VbUI+Z5Fp8Nc3LfGv00Zvj3iY2tTxCWGNl0fbbxn8mm2ntcHC8LuQqeZcJGRGwBqiTaTfQ8vg
	85nMGo9LuBu2bmdpOFTS2MyO6j25ZIo1OuQLZgvL4cmG9Wa8oQ0kLUvy06HfbwQIMGBPWjm34DF
	ddYgFiuzmffYwry5HPxV6+Y/5gFb5gjLjbh+W8f9TWYg6UyjzRNakI0n0GdIwOINHInfDA52IrN
	lxEhIEYFlLgknzyNQ
X-Received: by 2002:a05:7300:6c20:b0:38d:19f9:e12b with SMTP id 5a478bee46e88-38d19f9e2bbmr42090443eec.21.1798902817927;
        Sat, 02 Jan 2027 07:13:37 -0800 (PST)
Received: from distiller-vi0m.tail560161.ts.net ([2401:4900:8fee:ac15:5fae:ca3b:d022:dfb9])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d4f4535c9sm56443281eec.5.2027.01.02.07.13.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 02 Jan 2027 07:13:37 -0800 (PST)
From: Utsav Balar <utsavbalar1231@gmail.com>
To: Alexey Charkov <alchark@flipper.net>,
	Sebastian Reichel <sre@kernel.org>
Cc: Mark Brown <broonie@kernel.org>,
	Liam Girdwood <lgirdwood@gmail.com>,
	Heikki Krogerus <heikki.krogerus@linux.intel.com>,
	Badhri Jagan Sridharan <badhri@google.com>,
	Greg Kroah-Hartman <gregkh@linuxfoundation.org>,
	Rob Herring <robh@kernel.org>,
	Krzysztof Kozlowski <krzk+dt@kernel.org>,
	Conor Dooley <conor+dt@kernel.org>,
	linux-usb@vger.kernel.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH RFC 0/4] Silergy SY6862C power path switch and the FUSB302 sink path
Date: Sat,  2 Jan 2027 20:43:29 +0530
Message-ID: <20270102151329.d8df296cd1b6ee9a@lapis-mainline>
In-Reply-To: <CAKTNdwF2B2vM90WoygqUceHrhNibNH=QWtJs1kW0amNmOpeRkA@mail.gmail.com>
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline> <CAKTNdwF2B2vM90WoygqUceHrhNibNH=QWtJs1kW0amNmOpeRkA@mail.gmail.com>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi Alexey,

> This would read better if you named the board right away. A link to
> the schematic, if available, would be helpful, too.

It is the PamirAI Lapis One, I will put that first next time. The
schematic is not public.

> Sink supply sounds like an oxymoron:)

Fair, I will let that one sink.

> If you model the power path switch as a power supply, then you don't
> need to hack around the regulator core, and no binding changes would
> be needed

I like that, patches 3 and 4 would go away. The 5 V path would stay a
regulator, because the FUSB302 takes it as vbus-supply.

Sebastian, is that fine with you? Then I will write v2 that way.

Thanks,
Utsav
