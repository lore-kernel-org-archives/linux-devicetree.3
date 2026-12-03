Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796315348;
	b=eGGVASbQED8O+jkbJE3cg3tlWLejxAPjEPTdUniqxv4JxSfZEr+nXQcBdtG4FR358wpI
	 jBb+FCs5sYllMH3wV1BC9Tg0QYCe3tpfmkzTTlG5SKtOKTxx786BPqa/Zdq8U37Nr52FS
	 MsUO1ZM7k54p6U3tQicDARhdsHGEc2O6Y9dvZyJqnHxKQjX/UV6DlNt4WxPPsHXvcPTgE
	 rW1+uP8GIqjePxvoQvdS122qO6DUxqwJfq/BnVQrS5RfmJHQbNAYZzye040WqP86bhBgO
	 FRJyW0ES9itUtj4UbC0XnWmNuXIi+dTGk5HYYZ83ppSYKwGoHELDVbjJBAPN+mXQtlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796315348;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Message-ID:Date:MIME-Version:User-Agent:Subject:To:Cc:References:
	 Content-Language:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding;
	bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
	b=Ho7PLLGepCJ2Lb3duxrsHOp9irS9HLtwGzltXJyjrm6p6VVbKiCGxjZCY/WMnq1dyUmq
	 98EaseZJX8UOQcP7s4g+MCg4GSk2CcvkrsFaAV/qZ6/yxpnHqBt0hnuuAQC5MrhaTXpmS
	 O6K29rCyk8cT0fFsL6XX6Ohse8uUMDeX/F4b3e+oCATpYf/+STDToqO0GouZtLa+1TgMX
	 rldgStPXXTzeKhIqSWrY266xxw3vOzfRzBURK/dlO4G3GqzvbetbApC0q1Xf04fPAv2G2
	 wRjLSh1cjGTa60Jf27i1eDXn4GdYZHKB88E4n5uu85r+7zmJ0NarfBcD+oraChY1B8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=riscstar.com;
	spf=pass smtp.mailfrom=riscstar.com;
	dkim=pass header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7PElTj6l;
	arc=none smtp.remote-ip=209.85.161.42
Received: from mail-oo1-f42.google.com (mail-oo1-f42.google.com [209.85.161.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9918E606A683
	for <devicetree@vger.kernel.org>; Thu,  3 Dec 2026 16:29:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9918E606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=riscstar.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=riscstar.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=riscstar.com header.i=@riscstar.com header.a=rsa-sha256 header.s=google header.b=7PElTj6l
Received: by mail-oo1-f42.google.com with SMTP id 006d021491bc7-71bec1453ddso306991eaf.1
        for <devicetree@vger.kernel.org>; Thu, 03 Dec 2026 08:29:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=riscstar.com; s=google; t=1796315346; x=1796920146; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=7PElTj6l9c4YIMxd+8jcgIATUFbolDh6b3RUdJX52qr4QpxO42Pdn8lqGpqLT8O8NT
         cS8KfcZoKon2bb/CmU40TL9Z1jRE9mlO9E7NuFLUTtYoHtDQLUj/sDrgLwe/iQi2EI4/
         whktsB3kj+ptUNu8lDt0+N3Q+lFvh/18fpeRGbM8pyjYOYI1VOo26+Mt5xNx9WLJax3T
         ZOV/G48Iz9GYNuHGSWSobBQBgmrofsgzQ7FriNfhc7BQrIHhKljBGwufIBtQHyCNB/g9
         Vm8dL66EZq/ckRYJ8qd8SlVsZjo+rjRobAu7XMEmZM1SpVajmSJwEKuHtbQIn88qXY0M
         btPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796315346; x=1796920146;
        h=content-transfer-encoding:content-type:in-reply-to:from
         :content-language:references:cc:to:subject:user-agent:mime-version
         :date:message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Nzls/3s2qzjGbZqPdF9ADR8/FHhMI9yu+me2doaDW9I=;
        b=NRfSoyryqTzI6x9BPYCY2N0KQufNqihHoXZUbztfsWF7Oat3XNpfj1I7KKQMF9YWQ+
         l8XKnX9ZAL0hxt9yNJnkw/Fe5biu6/XjUdMKlp6hXMHvPZCy7UW0NWG2mBOknh/wsPbo
         75UOmhLutdF0u8pPkA8NDVG2uLk7om9vdZhO5Mw6t2sKwLnWPA+927Ky5b0ji6j0/ZHh
         114yhv37jCOmZG1wws+2noG7rMUGBwOZsMOI8jYxdN83gD96SmPKhXpvYyk2Ujj3dK4g
         avoLZ55ENGz8JxEb9pAdVf7+0FdlAwDYtZ6DgBXo5FCCnmek9Nmrq/J60mOMIG85fk65
         V4Kw==
X-Forwarded-Encrypted: i=1; AL+hErGxKk2YSLVjkghCqjSuH6iowGF0+dTKFYq+ZMqxXy9vcbhGg4sduEwKdj2thpNUB5sHAtnoJFCavNdk@vger.kernel.org
X-Gm-Message-State: APuU4Z+IcN542RyX6NXxknsKJDiH9jKVG4HRc0vj3CtRJ83EEkDmH2SI
	ChDeYFGB95nchf6dZfMNdcFBkuuw2CzMZIEtq74TDpIsXd7nzKdCirBCcL9S4LuvbIU=
X-Gm-Gg: AZFdTZcg1WgYw+nNlRx02YslKInJGkQ5ibBny6SeRFSiBK5Qc1fXq/0WB9rQBGDsBTk
	Uf+YJgFDGvJZShLVbNbuSW+8+yMt0Gh/yUukHma7hPXdmJPvUbPw3RH/PZSDP54q0CSG5bPWihy
	flBrZ2g54PeaedAR9qwjcto2Fq1SlJXh+oPYPP11Xp0iDAORrz6o1sLfW6reioQd7pdNf10MXw6
	s4G0EUIonXnYoJ3ZTCSQ0iA0/2LDyjdtRddH42tHvIgVWJyt5NXUpxTL9wmJT7d8SJTd9I6PeHI
	jKXo1hd/1+YXVuAduxfC/yUJaTXaw9TG5148OTDbwcO5BnLBFpbUXqh7EK5xEADUYkd99Cpxd2h
	eeEgrDiR3Xah2FExrwzXogJAi/8k0p0CbVxKyFyDn62cJa15tIdwbqbIvbnecGPI1oiqgiwI6FS
	KDDJRqgkeOwppKAPx/HLm9CKcm5uJ1xIZoozXDkR7fnRoB7IZbGOxaznWY8HslVz+qqd2JvDOZT
	okxKJR84PyHTMoD7sFrZ15FnbeNaDceLEIYv2Z08iSBqkdBNDzdkqGpmrMikN33WKsqGNHEYSRg
	xlyZwGF2sVPFnii6hlgaMGileElydzI=
X-Received: by 2002:a05:6820:162b:b0:71b:c1a8:b814 with SMTP id 006d021491bc7-71bc1a8c310mr10239478eaf.35.1796315346610;
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Received: from [172.22.22.28] ([76.156.233.211])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71bef0ce888sm37222eaf.4.2026.12.03.08.29.05
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Thu, 03 Dec 2026 08:29:06 -0800 (PST)
Message-ID: <d7db2bbe-058c-43b2-8ae7-8dafd12093d0@riscstar.com>
Date: Thu, 3 Dec 2026 10:29:05 -0600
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
Subject: Re: [PATCH v4 2/4] clk: toshiba: introduce a TC9564 clock driver
To: Jerome Brunet <jbrunet@baylibre.com>
Cc: sashiko-reviews@lists.linux.dev, linux-clk@vger.kernel.org,
 devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
References: <20261201160810.2422466-1-elder@riscstar.com>
 <20261201160810.2422466-3-elder@riscstar.com>
 <sashiko-outbox-243673@kernel.org>
 <872327a9-1c37-4af0-aab7-2e6707c5766f@riscstar.com>
 <179630455194.3767986.11607648073194181268.b4-reply@b4>
 <c827b20f-081d-496d-859b-bf9c6a4f5b83@riscstar.com>
 <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Language: en-US
From: Alex Elder <elder@riscstar.com>
In-Reply-To: <179631464066.3767986.13287406761565723851.b4-reply@b4>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit

On 12/3/26 10:17 AM, Jerome Brunet wrote:
>> The next version registers a single provider for all clocks.
>> That means there's just one clk_hw_onecell_data structure
>> with a hws[] array covering all clocks.
>>
>> The provider only exposes the gate clocks, and a custom "get"
>> function passes back the clk_hw pointer found within a subset
>> of the hws[] array that's associated with a (public) gate
>> clock ID.
>>
> Well I think you don't anything "custom". There is nothing fancy about
> your device. Just keep it simple

What I have now is simple, but rather than try to explain it,
I'll just send the v5 code and let you comment in that context.

Thanks.

					-Alex
