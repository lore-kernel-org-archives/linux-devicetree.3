Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798901709;
	b=EGKjDvgqMmqwcEC1F5fhmLtVrFEpWG++w+UVrNnt7+f5tnFM4X2Lr/62jje6EK6Z/SE7
	 nDMniX4U6DVTVVFhAJw2IXCwNqZ2WsAsgbTbEjMOIP+MQLXz5IuHtRclmBnbJ26Rnar8V
	 Cn0I6/QAQ5DKfjPYJaAINEFxyT7k9Q4GoL08BvhYbz/3LMux9YFzj7gwLIf7XxS5LsSFC
	 DUczLtu+2mCM1maze7YmPA0UB5TxpIqB5Ht508eytB4JnJf8O1ma0JCAOfpZuFkz/NCTY
	 8GcIZ3/ClG/bvE1bok6qgYCq2IM4Cctxfl+FDqjbmWuTsIjxpOvcXrbBPk7sVcEwRrA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798901709;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=Xp7w50IeUUM7n6it8fAEn8R9KKKN9gNtiopjFAvtnYY=;
	b=YzDhMSZULpg/PqBZzCQrqvEgO2w7PPbHtD3bCLfKV2m39h+E/wgp3zbeiRYAEe8Ammr0
	 j5qf+DwCPxv9YwkKArBrYblkuWkEBqd1+spJjwV+MUkaqgpz7OqmeV6N8IndYtbyMlijM
	 u9/A0XcL3YXzgCG4fX0cOb4C9SQ4PuZ9VYS35rOReRMNMRPGbwbfLvkXZPJKuQTw5/Mig
	 HxhQ9HKhHYsDvAP4aBSkVxYfyi/XDS3fvHpYDq//DMC4KYr1lUlpjWwsCiKE7El3u2E6B
	 Yklkrw+WWJuQsDXUflJtx9mnzdW6FNBCdqQER61DeGQQXW7lOZ4oN1U4PN0zxxaFEvA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=y2+LG2Rl;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC77A606A684
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 14:55:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BC77A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=y2+LG2Rl
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c599d98db65so1127218066b.1
        for <devicetree@vger.kernel.org>; Sat, 02 Jan 2027 06:55:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798901707; cv=none;
        d=google.com; s=arc-20260327;
        b=rZfku8RuiUd/lXUtoz0o/pSeOqD5OEpSmOzZdI1b2+M8t6zRGkG9CVwyFIZsI06Y2N
         zbJ10dZxPPIn5eFc6Z7/D0aUIU/tamiMTgO7f6utFn2dWRytL+tQKxa1KltJTB5EnXHQ
         UjvVS9hOpT/bXmh72RrLXYlcjD3AekgB4ZW9QHQuuoKpMl/hAqk/M2adlRb9Ns4epXkc
         fZgHO3WDkIkVM49TIh9f9PKak9SpxqB6xQKb4m19JH0bYCDWk9KZ/9McP52EatshCjja
         bRn2ed8b7ggXZ455kdokP4i2sZImEU8ebZ6dmpIlf7+pWeG5e0/s9th72kAIz91CEozn
         qU8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xp7w50IeUUM7n6it8fAEn8R9KKKN9gNtiopjFAvtnYY=;
        fh=y0NzUqzFOC1ZoRL25qm5dEzpsVsgVcMPkJ0Psf1Z/KM=;
        b=dcIJ3v88GycUeCqEAxwcbJKG4se8KWxQvPBMV6OoWqOmE0wdOLG3SlcYJGgUCNDtk2
         tOoX5XDMUOXLBEssFgF9Lxvy8EXpoY+4J+PprnWQ4JekJZmwF6GlR5om2AYwgfYwus29
         DLqlbUeCUF3hfmWMzzHJ1LLl5sU/tLvuzBHOHf9BslNAhIDrRsYotz2Qbxy0/J7NrPmN
         NHZxIJEuRPMss89jvAeSdk6gKQ+uRlwrXCHDOgED/UZePvF1d24nRjio8XC3304gp0Q4
         ax3b4kgqvCqQEpyJpGwHDHXZHQQASi2FTuwv9AcYRRph9KLsWTc5VeOAmnQtRJbRovdQ
         1pyQ==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1798901707; x=1799506507; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xp7w50IeUUM7n6it8fAEn8R9KKKN9gNtiopjFAvtnYY=;
        b=y2+LG2RlPdHYU9h3Fuvpqq7W4cnlqUDA7tKkd04/RRrN/mEJtz2xbLrwRi8qkfMjNX
         qOfFVcGOWa18sgc8HT3npCi9D7EjB6/hkM+jJs7FOexQ3eSSkUzN40+N01qfmoUKES2B
         QWq81PdMIV6XQt3h92K4QKuxaMSF8Qj0UtbUTAozc3FaR85QW1UQGB/RAMYtSOddl7p4
         LYFRQt+ajYs6UzER/nsQj28IBRywP2+a/VkdzN5qfLh5vs3jSdEGgyyzhn4+AI3DGkov
         YR8NiaNVJzuG+2Vyo1fIcMs80Tc7VrltxHBv0gNHcs4nl0O++zPhR1f/BrkRCP5UtbME
         ax4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798901707; x=1799506507;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xp7w50IeUUM7n6it8fAEn8R9KKKN9gNtiopjFAvtnYY=;
        b=cwpejlzbOiYPyaqsw4/7pmHT8AlIRU+QFyHSH0tzCC/FTLKxDb3nF5v/h4FYqwEkEd
         5lgkoBEQHZleonUwR6Dy6Yh3QDM5DQrIaI7+wd8scy1AcuI4npvy/fiTpORYXQdk90a3
         9lslp3GZsP0TNH5MFHXXtk2ZGbSGZ5qfLzwPuhba+4bFLJOfkirAMbxvKDJGPgQV1Qnd
         aqkIS9Rzmw9QtHTzBTfsCMClyHJGSS2Dww8PsGgx4i9l3X/6IVKoCxAJ5mH1m16q5+7p
         PRhNqFjt7x16AJ6XIoJ1vawf7mokLX20pCxTdrXXG49iHXuI5QfCBziY+yOeiu3LK/XS
         KvYw==
X-Forwarded-Encrypted: i=1; AL+hErHZ4+BUqCCcZKNenKIlglg+NMBWapCASIpFSXUuZ133QkW2BmkyuL6ZNufCtxTMFVHxzlJu/A5WZVRS@vger.kernel.org
X-Gm-Message-State: AB4q+uEaL10DpyB6kc2QgMB6BT3JLFBIj0uEmMn/0EUBTEyk+VTOJ7TZ
	rtQ4Ym/jyrtODiVxEMFfyZeSB4vfC7/i1k0Mdd45J/Q2EPBllTgEi62Lrfnk2IeYMWn1mL+AW7o
	uszZkG8QoNNBbxGbqDntIkhS89TNoNk1JnXGJukxMI2KSrRar0sRU0y4=
X-Gm-Gg: AZFdTZdutzXBEoOl6nqfU4CZ0ggMNW0J8aT8/aHg8ltS8PPBHD0ACHswv7ghF7vom81
	c+NIDvtTntTv+1/7lDOw2YcL+FSUalA/MjWz4dkMcyJxxWrVZ5Dkw5HWqF9+am7syGvoQMwPNUG
	zXbqdtJpbCdcopyn7yGhpyEFLdGS2V12/WhW1MnwKQyI31u6aypISM/DsM0i0cm9rPcPb5iXIck
	eB6hLkRMXETqZgq3eEStJzT/KcEHNVHZLaPgynCu0RJcVI8Z7n0LbCFnv+SUSE1okJCZVVT+HRH
	tZpRVW/zqm5XXfmxyU8us16bqVBET3IBeTNMb1mxV7MMSE6iuI9Vc+jYtwXJhhEirHdHMyO9+sg
	E6eJphNU5/3AqjTOsImE1TwpN33ijsVOSuOeZtvG1ZA0yCzhw/pf9hgI6o7tBgRrDGia/E5AfY0
	DESz2ihPL8Zi38cJhT1dXwkl9PnwWM9Hokpnw6ew==
X-Received: by 2002:a17:907:f442:b0:c5a:b517:a040 with SMTP id
 a640c23a62f3a-c5ab517a9e9mr349810866b.3.1798901707020; Sat, 02 Jan 2027
 06:55:07 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
In-Reply-To: <20270102141828.7594e14f3b2b21b3@lapis-mainline>
From: Alexey Charkov <alchark@flipper.net>
Date: Sat, 2 Jan 2027 18:54:55 +0400
X-Gm-Features: Aa3M54oRDFfVpUvFeR4IDZXAMIpURNX3y53rdmBktief157q9sDItAKyue-hsX4
Message-ID: <CAKTNdwF2B2vM90WoygqUceHrhNibNH=QWtJs1kW0amNmOpeRkA@mail.gmail.com>
Subject: Re: [PATCH RFC 0/4] Silergy SY6862C power path switch and the FUSB302
 sink path
To: Utsav Balar <utsavbalar1231@gmail.com>, Sebastian Reichel <sre@kernel.org>
Cc: Mark Brown <broonie@kernel.org>, Liam Girdwood <lgirdwood@gmail.com>, 
	Heikki Krogerus <heikki.krogerus@linux.intel.com>, 
	Badhri Jagan Sridharan <badhri@google.com>, Greg Kroah-Hartman <gregkh@linuxfoundation.org>, 
	Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>, 
	linux-usb@vger.kernel.org, devicetree@vger.kernel.org, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Jan 2, 2027 at 6:18=E2=80=AFPM Utsav Balar <utsavbalar1231@gmail.co=
m> wrote:
>
> Hello,
>
> The SY6862C sits between a USB Type-C connector, a 5 V supply and the inp=
ut
> of a battery charger. One of two paths conducts at a time, from the 5 V
> supply out to VBUS or from VBUS in to the charger. The CC lines of the po=
rt
> controller run through it as well.

This would read better if you named the board right away. A link to
the schematic, if available, would be helpful, too.

> I found no Linux driver for it. The registers are those of Silergy's
> SYV682x, for which the ChromiumOS EC firmware has a driver [1], so this o=
ne
> may fit those parts too. I can only test the SY6862C.
>
> Patches 1 and 2 add it, with each path as a regulator. A port controller
> already takes the 5 V one as vbus-supply. I found nothing in the tree tha=
t
> switches a sink path through a regulator, so patches 3 and 4 add a
> vbus-sink-supply to the FUSB302. Without them, a dual role port does not
> charge any more once it has sourced, because turning the 5 V path off
> leaves both paths open. That is why I send them together, although they a=
re
> for two trees.
>
> The sink path has to be switched when two ports share a charger input. Wi=
th
> the path of an unused port left closed, its VBUS stayed up, held by the
> other port.
>
> This is RFC because I would like opinions on these:
>
> - Is a regulator the right thing for the sink path?

To me this rather sounds like a power supply, not a regulator. Looping
in Sebastian.

> - Does vbus-sink-supply belong to the port controller, next to vbus-suppl=
y,
>   or to the connector?

Sink supply sounds like an oxymoron:)

> - The node of the switch is the 5 V path and its vchg child is the other
>   one. Would two child nodes be better?
>
> - A board without a battery that runs from this path loses power if the
>   regulator core turns it off as unused before a source was found, 30
>   seconds after boot, or when TCPM turns it off in a port reset. I have n=
ot
>   tried to solve that here, and I have no such board. Is there a good way=
?

If you model the power path switch as a power supply, then you don't
need to hack around the regulator core, and no binding changes would
be needed - you just chain the charger's psy behind your power path
switch's psy, and it just works seamlessly.

Best regards,
Alexey
