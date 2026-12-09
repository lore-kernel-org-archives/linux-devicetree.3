Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796834885;
	b=n195pl5LxLACp8/1apYtnL6scczE+YVq7Kio7kZ3P0k7wezSv/EWUC9TID7s8xB7YVmC
	 D3XfQGaoCDxJ0UJK/sNAsud+6ZWL098DtGzaSRJoreOn7KVnj1KThD44eNOkDpK9UMR87
	 BiO0rYWY++Mpoq0F4PgFHi1zI15wFFg54lOZRSjUyDmD6bnfrM3Yck53RnF1vqNtPzDLO
	 wCb136+DNBIugXQysDsFzvqgn5iMkS+mKwv43zKHdjRU5LBquWx4V3fVpzx400HzwpEAM
	 lsKaGKSPlOjBmCG3dN+QaXRL0LWVhxR2vOXEMejp9hx0gGtN4HJo46ClEgiR8HUdO4Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796834885;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
	b=txQwEDunyFp1KEZnGlf6gKHByRmI1rlmpo7SOYL2XMfCqwlgYj7DVhhq0MBP0kH8jNPv
	 P5QluLZNy+qo5MfL9NwPuaqtx/2kcFIfTq0sIgfeHQZlGzNmgQ+J5WYnvCttRrDbMVtGH
	 qFdGuu54v5mrQ/NtiVZt6kPQ89q8YlcqEcc1cf106TTOhGCydAPusDF77YPR6BYWWs+Nu
	 xhRi/ykYoWoEz4hzkRE/SXc7Vh1OAoLlw/qEAjvPD9sXPzvPtqYuNE2QlYuKV0hyRk3du
	 +oPu3ZINaF40v0FyZdif91cx1SLh9WEi8PVamsZvvVrjholaASK6owHqaV73l3S8dVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b="r9VdTBf/";
	arc=none smtp.remote-ip=209.85.161.53
Received: from mail-oo1-f53.google.com (mail-oo1-f53.google.com [209.85.161.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B97D606A33E
	for <devicetree@vger.kernel.org>; Wed,  9 Dec 2026 16:48:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B97D606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=r9VdTBf/
Received: by mail-oo1-f53.google.com with SMTP id 006d021491bc7-71b47eede22so628939eaf.2
        for <devicetree@vger.kernel.org>; Wed, 09 Dec 2026 08:48:05 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796834884; x=1797439684; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=r9VdTBf/nQm5JPNVVy4FuE273Wfi9vCiOC7v2IL6PPm7o+RV+QRghsfciejPAdQrtc
         HS7kyK/GnK4fgC/BaACzduaPZLhOAF7TNus1O8uWPKxUPfsATgxwHeuY+/TFaObsAREv
         O++sPfkExOnBFdEQosVq2Sn7lM5IIVMWRmgPWgU1s32Sb0PSfL8RKcGEK5YL9Jii9nx2
         ZZTsx1gD91+BCTwioH4uAq/WCTSdwU9wQroTDRkMEK2zQ7yGPrAnEbnGZu5qFEtLnbXu
         ERJDBEfj3MmtxzfXUKxwReZ7/hcRTlXQNbh4SjL9ACg40PMFTlmsEHAS0zY1mIgssI88
         jh8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796834884; x=1797439684;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gr3RZJD9vmr40GM1RdT+UxA0WyBbTcckvl/tQSdltdE=;
        b=hKXEUSl4hDj0hZQt54rYnKMgkpL35t4Jbi/hYO+n2ioosYEpwgHQVe3p3Lzi5zugEK
         1u5ogfkP2po/b+oiz8vKagt/+fkOdKR+WI6FD+w3mOcfDw4FQxIEh1iVGtGNsbJnnCcS
         rsqd/FLgAOwNKckk36ig1TxGqSG5mdOxho4p6gtZsooF4RL40+9q1OmJ5p4dX9GtOm0E
         mIIxwxakhdKaIuHdchkQcK59e1piVXXjq56Vq5HESJYchGa5uwkMgHzHLVaUpQFBNziC
         DyyutYQcM5BzUiCuaVdqq2UUmgn4WTVqsoGPQU+lGcIQIc/l2v6pzsmgyaQrTmlvwOZi
         9pVg==
X-Forwarded-Encrypted: i=1; AL+hErGQOHhOpqMMcKQFQUUVM8sCB0NQqF8CNyRU4Br00iaxfzD8mRui/JJEN2hUtYn1ldVOcm+tPraKgaBy@vger.kernel.org
X-Gm-Message-State: APuU4Z8y0eVKMvZis3I8kULtk3621DBDpmEXbyYJDDmeYb/lSnSd/wXT
	jFNEQ4JAXkH7pN5EXTIgYW2gEkob1gjjiIpmo2Mn5V5XqSzd4lOibU8PhlN9u+e/PKE=
X-Gm-Gg: AZFdTZeZBIUqaS6x+PNhBhkCwcIt/xl8RNWYOB69O3MansTU+3uV7kj9oqDCwSvsVzc
	r2eCsfCb0WLeDWizGut4MWkkFM2z4cpLpZreu2rQOMHorJsWiWSEr8canbzsRk6JAMkzGjQ87On
	w/510GfbQyXe0fR1+CL2Khga/bX7I77Lk2izdE2fUFBC29RmNCdnJWrDCMGShTBottElXeZ/TKK
	iJE89veaPFptUytN+2//pXCezaE2LMs5yderKjt8MLVme/2Mjzeh3RPAhF+fgljrZFwTZ11DUJJ
	MfQiW1mYqG1erThuW7j41S1PGK/y92E76N9/eltj3iba+X48f5lSJnsZr0aGX0ivjA53RF2hWde
	OX17vBUKlqtSuCwNPUS0hzgt8GbdAtRHnW5Y7SN/pWYNqEe6CCyxBNMSvODWu6dyjaLzS4rpGPD
	iPJqjnvXUzYQVGLrWdzcZiVxc/HsOXrPddBrxIYDUxeBfcw312kv2TqvUmpyaCOwBzkFgQlfZMe
	0NyztBTwu7lTsjaGZfKlYUJG5Ff/gWSvPot12wYJRm74lnnTgXQgUSYd0T7YpqSbYPhlBxNlyjM
	4rIs4WAaBJ1yhToiWX+ZEWWQl3kANKb4
X-Received: by 2002:a05:6820:c7c5:b0:6dc:e1c3:b2a7 with SMTP id 006d021491bc7-71c29a5cc1bmr1857076eaf.74.1796834884147;
        Wed, 09 Dec 2026 08:48:04 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d47aa27sm2920592a34.0.2026.12.09.08.48.03
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 09 Dec 2026 08:48:03 -0800 (PST)
Message-ID: <3e591ef7-41a6-4171-a4d5-d8b4e18ff34e@riscstar.com>
Date: Wed, 9 Dec 2026 10:48:02 -0600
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
Subject: Re: [PATCH v4 1/2] PCI: of: introduce of_pci_build_prop_ranges()
To: Rob Herring <robh@kernel.org>
Cc: Manivannan Sadhasivam <mani@kernel.org>, bhelgaas@google.com,
 krzk+dt@kernel.org, conor+dt@kernel.org, daniel@riscstar.com,
 mohd.anwar@oss.qualcomm.com, lorenzo.bianconi@oss.qualcomm.com,
 linux-pci@vger.kernel.org, devicetree@vger.kernel.org,
 linux-kernel@vger.kernel.org, Andrea della Porta <andrea.porta@suse.com>
References: <20261105212412.591931-1-elder@riscstar.com>
 <20261105212412.591931-2-elder@riscstar.com>
 <179665171109.82809.12982423677725704055.b4-reply@b4>
 <b41ae534-a4d7-4b49-90ce-19a5f23f697f@riscstar.com>
 <CAL_JsqKXYDCDQpYu-uimOHpXhdprwW80fEQrU4gUjeS+tnMDpA@mail.gmail.com>
 <axeNsj2UpTgSCjji@debian>
 <CAL_JsqJ8ZgZ3+S__TB1602s-VvEDjSbZfYhyiZCOYs_dSSNAMg@mail.gmail.com>
 <73a5a2e7-d772-4401-a2cf-479d8624c6b8@riscstar.com>
 <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <CAL_Jsq+xz6oywHrGe9evnh66ggCSuoGtRGfUZ7QL=3P2Px3CrA@mail.gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/9/26 10:32 AM, Rob Herring wrote:
>> dropped
>>       in the pci-ep-bus node name for a bus that supports
>>       multiple BARs.)
> You will find that that gives warnings. If you have 'reg' or non-bool
> 'ranges', you must have unit-address. When there are multiple entries,
> it should match the 1st one.

OK, thanks for the explanation.	-Alex
