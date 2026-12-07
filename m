Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796638444;
	b=M4i2cRAYwvzkUxc7NrRfdip2VOFwZB1UB2nkho5jfjLZsP6oDAwLe6+BGSHuMFRsiGSI
	 oc2J486hFUF6BS6NTOhC0dWzRCddNiQRg7nzXSb9d+C9dzP52dxDilIPElBjwKhSMu4zE
	 MDbhPdysmCM+baZH+Znn1vIf4v27pBWi1jfLZcaPHKrjeErfhet2AuqHCehn5TqwnTbQt
	 utT4684qfHruebqnxGM9BO7sUF66HTBAM4uRChyfu6QMiMCUFiUZYJaTi2o1upVzwDQUc
	 taRwvFKb3ygFLV9f/us9sxKjn/bh5r+KjKZQoauwCEMUTVUMtIQYz6J5DCPiFJ9TvuA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796638444;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
	b=U7uOjBqWnO9PqOaUJrVAePDUycG04Gfx7rKxz9oqkFrPuECj4qI5aG0eqwEo0qmsVrXZ
	 FuOftrvrTFRcsAbeuK6qbnPK5N39m4+dG2mvlesdRa75stAmCRXEcxTrnswS/twabnJmP
	 LW5i/IFSsQUAx0GPzDKwG8hNbBz4bHrRmyXhDhtC8oZfS5d7GKOSnUIZvrzS7tZIkwghS
	 bNCGL5GWRNifDDNRPp4SgrFH+WR852iMo9wOvh6kBHQAHR9CO6bai0WN9ULgySpMxd+Ad
	 ocme8bZl49QSsrs/o+kgAkHJjq9YOhOywQU3zLtHh4x7V8J9RJLvsq5n5evrdxYEo0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=flipper.net;
	spf=pass smtp.mailfrom=flipper.net;
	dkim=pass header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b="Oh/9XOBf";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 391F7606A31D
	for <devicetree@vger.kernel.org>; Mon,  7 Dec 2026 10:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 391F7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=flipper.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flipper.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=flipper.net header.i=@flipper.net header.a=rsa-sha256 header.s=google header.b=Oh/9XOBf
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c5336a723adso253877266b.2
        for <devicetree@vger.kernel.org>; Mon, 07 Dec 2026 02:14:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796638442; cv=none;
        d=google.com; s=arc-20260327;
        b=hqAyRn+CEddj6meGGYKs8867vmHwq0eN9IPE3PC3XWCh/hYPxeraqyHMa6KgsNQY4h
         spCGv/LxnQjvLBMjRTwdQtSc0cm0+jcb2b1b9JsonaSRZmEBtUohAuuZUw4IwefihLa1
         jj/0CBPHP20a5kL0XY3bIXNS8yBwG0mnf8y/jYhNB2Za9/tR7+NkecSYTe+FKj6ZdJK4
         wyM/N41VymA04LSesE+zoWMsA+JnSOYAENxhsSnLyoHn0qAd/Qb4pLVrk7RHgZiVWQ1A
         Czuqk/oN+Cn+gLRJUsYDwMDCbkjTEbyJLSellEtw2Nw3G+8aD6xgo6SY6tysQyR08QID
         Z+7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        fh=LpK3epLbhZ/TjC508OlHwyJhGbjeURGB5DEKUIozTSs=;
        b=amU5XvHfXxO/wEfOTWwrP69WFbRiBdJIRotJ2ZmyC65j4LL08ZYi+dsPCZWn0/kTvr
         eiZM4rCR2fYJ7ywRXwlwjmcWd5sfxzc6ViFrgch2eZLz9xRyJgztcFCy60RKOdnjpCnx
         37NekWA9EXYrAOJ7Q2JJc6/ClRIEZGUyCXOYMABKMv/onKsKvrWyypzicypqwJA3hfte
         dKfaPjUVWL8/9/xxrQJbkAgFL0ZWE2PUEW4JUgsXg9TgnHW/cxFWO8qI4KD76onoDPYa
         ByBZWYJMk6Qnmbe5bykzLRf9hHuw8TRRexV3azqO5j6cGI6QhAecyQCi9WToH/EQ7yWQ
         9VNA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=flipper.net; s=google; t=1796638442; x=1797243242; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        b=Oh/9XOBfU/d5Hwjf4ydKfBG6XiKDUwFV4r42KhHEgGit0UREtwAYKt2925kJ7UZ+qV
         mb/9TbuAaRhABSv+p/OVDgzSwONbh4hQr+E7u4fK2g2/a7YGE6bWWJ01gquStXQsjD58
         J4vtipRrNL0uN2wkQkREJ//5vevYiVo8w8uavV7o2/qGKL3BArk6/7y0ExhCjg1Qrmbb
         QAaNaYe9ZTRULr7XerqlwUeel3KxHjiQym5LpvADCC/NLltANmE4fGB61Eh6g6x9NeDa
         RdG5dZacVy+NbZDtvUGq4reT3H3VECxzjvg5D4Sbg1cFTgnJcDcXAm/ganHWxPlyajvd
         J/jw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796638442; x=1797243242;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rGI0fKjPafukgrL+TYRO/xkut8LMDQRm2nCdenwvclM=;
        b=uVjcnWkVnLpgDoIFhEoxYHQracQM+6G9z5B1KEdE4or7PUUmyA+GtnV8cBsYQ564Eo
         eAIX8TF1BuAPSJhS6U5h+eUGJ+iVs0VOq7cD4wlLjbp/ZMOOpN0dhC/9LOriwi9Lh3Ij
         inTeFJCcw1ZmZrbk/0SfGCZZucbG0XpLm3KQqk/0h+tSHLI4eHSR41z707VUtE3wg7zM
         vYbhRJrhSgK7ZjkE+7zy2/X6NsgIfVRUAIjbShJIIXN24WkJh2Y5F3JzLsaZ9/nG9qGv
         7favf0VddKhBwAiaZlbjhTSgqUZZhjNcb398z/ZBA8muYA/JEly3utuan46t66vtg8Zj
         bmCA==
X-Gm-Message-State: APuU4Z+7NmGheAEk9N9WtMqYFJy9N7HkDmXUtThy/zn1YMu/YLxBADFj
	w1OFjG4gZbeBeRn2/RIylFFJ9/ggosCSG0xQAH3zOttYXYkJrcSFtm1YFMX8ONr6Hk8UGaDCqQW
	gu49KlYtrGp5XnkY1W2TZy4TCh2w7udZbsyICsnI6dCJoQNt4grXQzVQ=
X-Gm-Gg: AZFdTZcl3salDCWki1IsHWHSINgGylieE5/h9nB12nFoRjnS3lQA5cj0YxxbdxwFJ58
	ZBtWCYQk3vQtjyRLQq5tYKH88El0iMduTvs3s4KkKTw/IUtLwORAJ6FeaWqybOcpchCgHIILjYP
	uoQqluDnEzvZJeE4cKYgj6gqDCp1J6yfxCejCsIoc8WiIYMyuYG/Tz6kiOnCK+xPIfnELBor7ah
	hvVYixhNNTXC9K8/bmXcVZhcloOR3fLKDnvfQBs4qW4HC8QrgLgRiL1VT24jdgYK50ndeWzrBqe
	/0T7/4M+EEy34RKSNTR7FYUO6TdgnRo3O3C5yZItXeztoBvKQGNbLJDSt9+buPxIMTZQfnWYsqV
	VesWcRz27ph1lVy//9DlCzf9eVsR1lIs0oiSuZ8hJdoe0VUFXbzxctB76YRPPlbq75HxDNg==
X-Received: by 2002:a17:906:994d:b0:c52:75eb:b444 with SMTP id
 a640c23a62f3a-c5275ebb74bmr367035466b.12.1796638441209; Mon, 07 Dec 2026
 02:14:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207-battery-charge-temp-range-v2-0-63894c48af54@flipper.net>
 <20261207-battery-charge-temp-range-v2-1-63894c48af54@flipper.net> <sashiko-outbox-253722@kernel.org>
In-Reply-To: <sashiko-outbox-253722@kernel.org>
From: Alexey Charkov <alchark@flipper.net>
Date: Mon, 7 Dec 2026 14:13:53 +0400
X-Gm-Features: Aa3M54pwnOx06dwgQUvBnrcC9sh92_UouLe8EhBeM6VyStF8OglvWcdHYNyohoM
Message-ID: <CAKTNdwEQv9RN72V+Lk7cH7H+hiU9UAvzhrvaQapgZ26S8j1LVQ@mail.gmail.com>
Subject: Re: [PATCH v2 1/3] dt-bindings: power: supply: battery: Add a
 charging temperature range
To: sashiko-reviews@lists.linux.dev, Sebastian Reichel <sre@kernel.org>
Cc: devicetree@vger.kernel.org, robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 7, 2026 at 1:44=E2=80=AFPM <sashiko-bot@kernel.org> wrote:
>
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Medium] dt-bindings: power: supply: charge-range-celsius fails open
>   in chargers
> --
>
> commit 82301d24d5262f5f4f7608844db81866ca924dbd
> Author: Alexey Charkov <alchark@flipper.net>
>
> dt-bindings: power: supply: battery: Add a charging temperature range
>
> This commit adds charge-range-celsius along with alert-temperature
> charging current and voltage properties to the battery binding, and
> redefines operating-range-celsius as the discharging temperature range.
>
> > diff --git a/Documentation/devicetree/bindings/power/supply/battery.yam=
l b/Documentation/devicetree/bindings/power/supply/battery.yaml
> > index 9575ee1491bb2..6c034609621fe 100644
> > --- a/Documentation/devicetree/bindings/power/supply/battery.yaml
> > +++ b/Documentation/devicetree/bindings/power/supply/battery.yaml
> > @@ -111,11 +111,20 @@ properties:
> >        for each of the battery capacity lookup table.
> >
> >    operating-range-celsius:
> > -    description: operating temperature range of a battery
> > +    description: operating temperature range of a battery, in which it=
 can be
> > +      discharged. Charging may be further restricted by charge-range-c=
elsius.
> >      items:
> >        - description: minimum temperature at which battery can operate
> >        - description: maximum temperature at which battery can operate
> >
> > +  charge-range-celsius:
> > +    description: temperature range in which the battery can be charged=
, within
> > +      operating-range-celsius. If absent, the battery can be charged i=
n all of
> > +      operating-range-celsius. Outside this range the battery is not c=
harged.
> > +    items:
> > +      - description: minimum temperature at which battery can be charg=
ed
> > +      - description: maximum temperature at which battery can be charg=
ed
>
> [Severity: Medium]
> Does redefining operating-range-celsius as the wider discharging range
> and restricting charging with an optional charge-range-celsius fail open
> on older kernels and existing charger drivers?

I disagree. It's not redefining; it's spelling out the meaning of the
property as designed. Operating range is distinct from charging range,
and this patch makes the distinction explicit.

> If a devicetree widens operating-range-celsius to the discharging range
> (such as -30 to 50 C) and relies on charge-range-celsius (0 to 45 C) to
> bound charging, any kernel or driver that ignores charge-range-celsius
> will charge across the full discharging range.

This only means the affected kernels/drivers need fixing. Operating
range is a range outside which ANY battery operation must cease, so by
construction, so it's the superset of the charge and discharge ranges.

> In the current tree, smb347_get_battery_info() and
> ab8500_chargalg_check_temp() still program hard charging cutoffs from
> info->temp_min and info->temp_max (operating-range-celsius).  Charging
> cells outside their rated range risks lithium plating or thermal damage.
>
> power_supply_battery_info_get_prop() also exposes info->temp_min and
> info->temp_max via sysfs temp_min and temp_max, which
> Documentation/ABI/testing/sysfs-class-power defines as charging limits.
>
> Adding a separate discharging range property while keeping
> operating-range-celsius as the charging limit would fail closed instead.

That would only make it confusing IMO. @Sebastian, your call: you're
the power supply guru :)

> Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-battery-=
charge-temp-range-v2-0-63894c48af54@flipper.net?part=3D1

Best regards,
Alexey
