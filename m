Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797121040;
	b=jp644Tv3lTz+SGcAHbt6MkW+CUYBbEI/cqpbKABf3YaoLYd5s+/wVYX1LJfc06QThHee
	 Y+3xukvNd4Fv2CTh3Mo/NR8mMV04VN1ms4xOiPt4vfZFhZ40CUr5nuoha7fIb37eQlnR/
	 MUm+mllkhuBYP5TwZTTcWoWYvNCCLojjFTXgETPmywOCEhq/Z6ioiO4pT88PvXISwKfjH
	 niJffwis7iHMKk8+9Vh7pslE8oOYkP7qAEYuttgiIl94fC4JGVKD414/cmBGzn9qK2BwK
	 NS27xDrzmE4m6TG3SGNEdn1Fp8nUZmCleOfyVd2w0S9Y9fUy29HE31ax5dVNlaKw8Xg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797121040;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:From:In-Reply-To:References:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
	b=xyHxE5qU5HCw5UChp/eJ5rwJeMBdhs1FtgSqnf4N0+bdgZy2w7DsL6EW1cTVEsGe8a1p
	 6jB1dNcKQa3v7313TjYUNSd6QYwX+1E11M++13XKltnwYqKVQdEpY5Xyh8C8M3dojU0rZ
	 6HlK/uc8LO8q4NDxsa4QtOVZ1riN+vUXFEKaOtw633twodDdusHsR8NVjZ73gs27hRNse
	 w3wB37tpBF3Hjr1RYo9IXcEyIFoGBcI8h3w2Ohx3hm9erOzl9S2AoKxXI3Er8urTDOR2I
	 CZubhMH6hfY1DmiuoRPY8iYsyrcxM/d0R7Kzeh/D6tgWy6MfMDBpovw5ZzR5W2iS1SA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJzKI6MM;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.181
Received: from mail-yw1-f181.google.com (mail-yw1-f181.google.com [209.85.128.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA0A5606A334
	for <devicetree@vger.kernel.org>; Sun, 13 Dec 2026 00:17:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA0A5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LJzKI6MM
Received: by mail-yw1-f181.google.com with SMTP id 00721157ae682-8b51871c5c4so13000797b3.1
        for <devicetree@vger.kernel.org>; Sat, 12 Dec 2026 16:17:19 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797121039; cv=none;
        d=google.com; s=arc-20260327;
        b=dEsYLZ3uTJhUX0Ihirznuv9fRV5an25cLh9Y18ocC/PqBLZmOtZBq335ez0o3uu8JR
         e7Nkn/OECyH2K2KDnmZZT4d3La/QHX6iNNdJYOclynTwrGFhRIOu2NuSKhDmT/N9YtBo
         skaEAesmOmq2Inkr1BTTMOeuDwNQnGPbzeDTrrjXBfYy46fLuzPxrlsnErFxWU0/ChDy
         TJe832x0KpH+kh0VLnGFLPhw7B9i5jAD3TABIW3w6syzN3fyWx9IFvfNr2R4Op35Ga4M
         LPrAMDUCJ989XFL7LWR2NSs1RhREhlmA1XM8to7dHRUmcSqaE/k2pv0xnYf1yCeQyIOV
         ZpOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        fh=CPJbpzsHaRinq51FOVbmUjIUMTzWIL6gsYCK2hKrlKY=;
        b=ozRuWMRSZwdwEazX7ra+oEh75QfCMBw/hSwcvVLtgSsHqKD4jspFIqXNiuFXhqPxpN
         E6SrCN03J/OscOlr20QSPE3E2aEubXN/aWd7cuRJTwyK4sk5Cs4a+8/DFUrhfL8XM3+2
         MNTTah+0ub6FCbVnm/JSasLsBp3aWLEsovAF/iUDZnt/+DN7g+5LAKXiVI3in3G0qDKz
         /i3rYaxAKS1wD9XGDkzSb8Dt3ZuadEzO/nID4MQcmSVYpqJ51ycfy0cfFkK5YsZxJQxp
         os9krQub5aALhQHzsZvCKki+havrLutJTEJFBisN/z4MYOnRJGtxZs5eVS1z2dZv0dLE
         EzRw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797121039; x=1797725839; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=LJzKI6MMGdAdXjmk+7kMG5ySr70OuvkMvHPtd246r8uHmNjLFjL8NksbqsxudvavoZ
         caq8WXB2h2qUEcqijFl0KrY45tv17O5RCZcujIEL0jTz7GkaBBv+2gTgtHeOqs9gExo0
         kafZ4Y+iRPKjmOPkHfcFvwr6qbP7fztUx4N+3TwJt7J4DPblX6gtceBMnKrO4DMwp44A
         fqFC+hlmxhHXFFOSgIsd0IZNrTrAq3P/yLOQ+TRft6rhVCitKEyVPM5gR6imVBVNhLu0
         +L0LZGfol4bCRfHbv6P6mS58otl/bGdGXIQC/fBccw8XuVvwrIaw2P/s5t95GQzo8QnK
         e3Pw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797121039; x=1797725839;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=k6ODnt8nsfR5bGlvqFZrB+8sd2QBdi0eXmfXebNd4no=;
        b=zNP8GSTOj6zH/ILQNnYsMsDgNoLGfP/ANLUA4ErlIO0lcv2VhLN7M/NjdUuYe5JzD5
         9OatY34w842q3nvUmu93BdtsttNNzVw/MlIBtzUD8438NcVKe/34dPUrHAnMDvF2umm1
         2Rb8b3NQSsQPZvV7ThSOCtWc88cgB894Io1nrlX08GYPDxeVeQD12+jIWvrw4fuDwWnS
         aqq5SAF2q+fPyWHap71fMQGQeBnw3RhMKFrsa6K8TvTkCsAm3VqSXOytvwT2nOGF/O4i
         2qyTIr2mwJ+mc22GUV5Ui4uKQ/f0glRf6sr64iR+aXCmBrMLatOd38xJx6MTqBv4U2C9
         IHbQ==
X-Forwarded-Encrypted: i=1; AL+hErG0sFus3SbszJGapjgjSCK3sG/yvjL3axHsr0/BIIXQVRYnFxECavo0BxtlUKnMNkoMkIxM0AW2L4I+@vger.kernel.org
X-Gm-Message-State: AB4q+uFK8ynHWna0R5EfwMLiITk2EJWIaRI6RINEhMRJZLOoRiI3ZlPt
	lCGj/TUTT1xGVLWY3buUQRRqDCYbfp3WFf6Jh6+KqdzfjvaYATBVSRABVyjf8ivAtJo961EVTye
	8xdgMy5kQdhK4CeSlZhgtX4gg32V3Z9s=
X-Gm-Gg: AZFdTZcms+yCHT/5RUaUJn4WMLdPQ3MuBikKyRmNzoBYpE4S26n2WV35r3ct3MgkSoR
	2iBMM1Md1OtZawltkquRM2RmgItlbf/fx5CzTeNxcjezIZM+HMRAxTRCDzRrL8gk5JNp3gimlJ3
	pbrK0J6ziTSVYGugvDrJQ0bKw0dQxqK3zu6IVkte6PuBADoE9cyq4nesvAmbg207ed3KQyex0So
	TFShuJSP+3QpTWcunskeRyJRS82K2NXDctQm8nr1E+X8O3DdPbfwpMqk/QBTIXTCZp+Bka3Zpo+
	O3oNFF/xACV4VeiQPcMRAR+rsypf0HiiTx/kYvZh6wbYIre0c6EHNTZdRMGi3PDhdliOXvplEfP
	CHzpHKaizUH7xSgvLMUUAnaQ/fhRKPJPgt9kuYhYARlEydrQtJE4ZeAlflr+FrXCs07G4Vur4QS
	axjgf5UQca5FyZO5eXcir18zBGm4N14w6aeXDblKIImwCH8CWyf32oWg2Uo2Mw0NiXtSQAHwsX8
	sFSkQC5POCCsvPnD/ksZkVsaxFUIdn9BibFWsBxEQ==
X-Received: by 2002:a05:690e:11ce:b0:67c:2ae8:dc65 with SMTP id
 956f58d0204a3-6805eebb8c3mr1271167d50.46.1797121038930; Sat, 12 Dec 2026
 16:17:18 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:17:18 -0500
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Sat, 12 Dec 2026 19:16:35 -0500
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Sat, 12 Dec 2026 19:16:34 -0500
From: dormancygrace@gmail.com
In-Reply-To: <sashiko-outbox-266089@kernel.org>
References: <20261211-mt7620-ethernet-rfc-20261208-v4-0-9c7c415f278f@gmail.com>
 <20261211-mt7620-ethernet-rfc-20261208-v4-5-9c7c415f278f@gmail.com> <sashiko-outbox-266089@kernel.org>
Date: Sat, 12 Dec 2026 19:17:18 -0500
X-Gm-Features: Aa3M54rxrQB8XLBGX7R_T72zg9oixsU2Jqx1Ul3foamlvUL0T6KEcn2pVbGpFXo
Message-ID: <CAKb52UQkhXkkJKgKCp01Bj7r8D003X9XQFN1fta7wg5_YAEdFA@mail.gmail.com>
Subject: Re: [PATCH RFC net-next v4 5/5] net: ethernet: mtk_eth_soc: report
 MT7620 CPU GDM1 statistics
To: sashiko-reviews@lists.linux.dev
Cc: netdev@vger.kernel.org, devicetree@vger.kernel.org, robh@kernel.org, 
	conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

Hi,

> Should rx_checksum_errors be exposed through netdev_stat_ops instead of
> adding a new ethtool -S counter for MT7620?

Yes. GDM1 counts packets with a bad IP, TCP or UDP checksum and has
no per-queue breakdown. In v5 I report rx-csum-bad in get_base_stats
and omit the private statistics callbacks for this MAC.

On MT7620A, three bad IPv4 UDP datagrams increased rx-csum-bad by
three with RX checksumming disabled and by another three with it
enabled. In each mode the UDP socket received all three valid packets
and none of the bad ones. Repeated ethtool -S queries still returned
the switch CPU port statistics on the DSA conduit.

Thanks,
Gleb
