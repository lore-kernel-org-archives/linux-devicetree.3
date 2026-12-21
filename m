Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847199;
	b=VG25rfZanFLbx7s0+xaSCirv7ynWvs8I8zgL6G7pver84UIJvFtW9eBt6JGgmYkVO/uV
	 4tH7+lIP5mb5ysNOHF+yUB2adFcab+ehMwutHzMbG9PQC43xsJKfnqlfUjgpLP4GmYC+k
	 hl6qkQyWFZE6cYai5fZIQ20CGGC3ziLwdcMl3TByz7Z2yhsQxZ7yGUSlfrSqD3gXdqVvf
	 lvuOgYeXrgAzWvqzkhJ8bC+1BFYaPSNveCtMDmY71PGmu0cKA/+kx+hKloxJGnW6Q8jxU
	 PA/Wwgfl/03fKx73lC4OBDCSTqCTHti5KOnNm/XQ9FobcD5Rocz+dhghXbDuOKcdKeQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847199;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 X-Received:Received:From:To:Cc:Subject:In-Reply-To:References:Date:
	 Message-ID:MIME-Version:Content-Type;
	bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
	b=SjZ5Pr6sRveaWv6d5qQLnW/AjBzIsFOfhQpize6SmflGqLja7CqzwC7nLxyySjjiS0qa
	 pR3jFUoynswQCoMkhGQg6fQhd5BfSm4nZ8BEjvGpoq5qhSRfXMDC96sRmvT5yRxhhLM5W
	 EJGd46W2QRC5pnu7sV6/Rp20AUWb3zWvWqwRFumXIUtnKDDT5j2GyU2iW6b8dlUy2oA25
	 VmMGZ5QMiyDZ1xKqIjHRoEzK4sdfzQn/YS9bjs8+izWXgVI5pLGUnWTkBFgc62fABlXXd
	 OonIqHHLa+h42Kk3rlGkeJf+BXDkxb/nkC/WtewEwDzrklYqNaASub740+9acH9UjYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hkzb0hhh;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ptbW4Ddb;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A60F7606A339
	for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 09:59:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A60F7606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=Hkzb0hhh;
	dkim=pass (2048-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=google header.b=ptbW4Ddb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797847197;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
	b=Hkzb0hhhivNrUJSe/oD+ClZn13OHiiNJp6nQCfURZg1UxEZK2YcopxM+Z4qc9H+8zWKqvT
	nifXKMM3IcxfJEIM162yKOBRPaD/TRpgEJfH9jKZbJHXfOtZyEhv9KE0/BL8KtrsnrOZQl
	HD6jsFY2gpNkUk/ErrLTco7QoN/sH2c=
Received: from mail-wr1-f72.google.com (mail-wr1-f72.google.com
 [209.85.221.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-675-Qc63awYPNKagkIbdWtPhCQ-1; Mon, 21 Dec 2026 09:59:53 +0000
X-MC-Unique: Qc63awYPNKagkIbdWtPhCQ-1
X-Mimecast-MFC-AGG-ID: Qc63awYPNKagkIbdWtPhCQ_1797847193
Received: by mail-wr1-f72.google.com with SMTP id ffacd0b85a97d-4efda21ee5aso503751f8f.0
        for <devicetree@vger.kernel.org>; Mon, 21 Dec 2026 01:59:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=redhat.com; s=google; t=1797847193; x=1798451993; darn=vger.kernel.org;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
        b=ptbW4Ddbrcs2rCPEDM7vLtVYR1SOXINitoL94XjZJkWjO41rYUCe+hjTejwlhYpbI5
         7OUJ+7VQCizhQlmnHBYVrzc65M8t/o56sEo+JBSSGVDNj1Wx8UE5Ja3pLtf/0cGYXLc4
         i0qVIq1JqtH1PwURHhgryK7RbSOAdoHfNJBG4YMzSvFDVIKxCNhsI0rsx/OkhzGI04Wd
         E7eu/t+6sJGDYj7gaL+bqyL5rPW8LJxPZV1WD+2rL+wuIH6slBNhbebQzGg0DMFfwiTh
         ipyWQs+Qb8dQNImZQSdwwZswMW25jI7pUe9WNG1gdy7xaOwfaecUGV4Zd3uxHR7HvVYk
         BfWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797847193; x=1798451993;
        h=content-type:mime-version:message-id:date:references:in-reply-to
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=6zZuSKhcQv6WRBSTMSFfzsPoQdqExtOoQ+L/PiezqZ8=;
        b=uaZUYrnydpX3+Av8XXN3yw9SvDPdPaVWVrkrMcgvVwHY4WgOpLepw9MrTUAXLLpLd0
         TviEcB3Nl1ZZeB7gWTNcFIHKTGFb1noXCASRaEpBMeVaTvT182GtnQHn5wcfvL4dmPVz
         DJ6kSuStEw28jXtXpu9fIuUIGzxsgNbsC3A9ZP66BIGHwCeTbOAz5Q8jqIYnBh8eubFX
         MOjwnhXpwbizKmz+O34u78kQ/kfQMDJvFsxuoqXrOtbB4clRN+NPSZp51d0dCUYIkTNW
         z2wpErruBp0UTkTWr5TZhzoEr+9qTEZq79ui5q49NwXKg7GciJtDSxpl7vZIvtrRZxhA
         fSZg==
X-Forwarded-Encrypted: i=1; AL+hErEr/Ot++Z2kDJLmKJhKEXpXLmIZoKnEUHGcSA2/8mpB6f4roFbq/lP2HlTDkwzk92rtsLQxbiQZSmFv@vger.kernel.org
X-Gm-Message-State: AB4q+uEEwa8Ibq/bjB0+CEwvatm5vZusEf//ibUldaoaIDYL3jfAYG0d
	usZ9fJLM5yfvhz2GcgO9lz0nsRHo81De70VcqjlTMKiEbHqjdVMqDwza3WsLoBjo+Kouubqc7BR
	wRofR2VNMJVEPMizSJXpnNsuHjUJ9eErByBa82UcKH2EpojhULw7iVBXRsBn0mFM=
X-Gm-Gg: AZFdTZfnKC6I5cpAW7Bo5CdaVcqH8HKAG6Gdl6pkRDLikM7f8wuTvtBgJMfL+cIjmHl
	vhkR+HkaUo6blNSMY4T2FZKJZJSitu/pYUva0bBGYJ6pf0vCy7nrQTE7EaAjKEc9v5iUa/gsFB+
	NyuEql4LCHOXNgF41Wr8Qt9aPFreLI1M7YKBfutOyt5jrzPvb/+sg10bQV68Vd23mp92dOOcCs5
	cpjApeCtCraJGicEgf5NJoc+EQRJatXswvFRFoV9ehg6NlB7iM2GcQYXZ4+ncnx04ZuOBr64PBe
	C6MRo9M2z9SIeYT4AogO12ZqteZ+D4pPrc7xGqVWs0nDaKgxCm6g2WZ1gVTXHN9XxXGbFeJc7rr
	2jR3CWXjsQgGbaXQX8tNzGk3O8Y3ZAKpwNQ11jaYq4SYn7dj1NpaMGDLL3Lmx/s0T7c8kCOH9ta
	kGrgD7/XuTT0BKCwchooNe1faixRC17NDHmTpLYXgqpANYaWj+Tg==
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4eee2765317mr9503316f8f.50.1797847192458;
        Mon, 21 Dec 2026 01:59:52 -0800 (PST)
X-Received: by 2002:adf:ee0d:0:b0:4a7:1fca:e52e with SMTP id ffacd0b85a97d-4eee2765317mr9503260f8f.50.1797847191964;
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
Received: from localhost (62-151-111-63.jazzfree.ya.com. [62.151.111.63])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm10993621f8f.58.2026.12.21.01.59.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 01:59:51 -0800 (PST)
From: Javier Martinez Canillas <javierm@redhat.com>
To: Fabio Piparo <holofermes@gmail.com>
Cc: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>, Maxime Ripard
 <mripard@kernel.org>, Thomas Zimmermann <tzimmermann@suse.de>, David
 Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Rob Herring
 <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley
 <conor+dt@kernel.org>, Amit Barzilai <amit.barzilai22@gmail.com>, Mario
 Limonciello <mario.limonciello@amd.com>, dri-devel@lists.freedesktop.org,
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH 2/2] drm/ssd130x: Add SSD1322_FAMILY and move the
 SSD1322 to it
In-Reply-To: <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
References: <20261029205751.3513474-1-holofermes@gmail.com>
 <20261029205751.3513474-3-holofermes@gmail.com>
 <xlv1zevcsyy4.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
 <CAB3Lz5Y3ibArF33ro3-L9bNmtRbic9qgVAM90JkDKLq_UeN2=g@mail.gmail.com>
Date: Mon, 21 Dec 2026 10:59:50 +0100
Message-ID: <xlv18q1jnecp.fsf@fmartine-thinkpadx1carbongen12.rmtes.csb>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

Fabio Piparo <holofermes@gmail.com> writes:

Hello Fabio,

> Hi Javier,
>
> Thanks for the detailed review, much appreciated.
>

You are welcome.

> On Fri, Nov 13, 2026 at 7:22 AM Javier Martinez Canillas
> <javierm@redhat.com> wrote:
>> Instead, what about adding an .init and .set_contrast function pointers
>> to struct ssd130x_deviceinfo ? That way, you could for example use the
>> same ssd132x_encoder_atomic_enable() and just lookup the deviceinfo's
>> .init, instead of unconditionally call to the ssd132x_init() helper.
>>
>> The same comment applies for the rest of your logic, I really think that
>> you could make extend the other ssd132x helpers to accommodate for the
>> SSD1322 differences.
>>
>> For example, having a device_info .nibble_hi_first, .segment_width and
>> .needs_write_ram fields for ssd132x_update_rect(), etc.
>>
>> I believe doing it this way would make the driver more organized. But
>> maybe I'm missing subtleties, so I want to know your thoughts on this.
>
> This approach makes sense, and I'll rework v2 along those lines.
>

Perfect, thanks a lot.

> My understanding is that on SSD1325 and SSD1327, one column address is
> 2 pixels and 1 byte. However on SSD1322, one column address is 4 pixels
> and 2 bytes, while each byte still holds 2 pixels. My direction would be
> to use segment_width for column addressing and alignment, while buffer
> sizing, pitch, and the packing loop need to stay at 2 pixels per byte.

This makes sense.

> But, since v2 touches the shared ssd132x path and the init and contrast
> dispatch for existing variants, I'll only be able to test it on SSD1322
> hardware here and not on SSD1325 or SSD1327.
>

That's Ok, I've a SSD1327 and I can test your patches with that display.

> Finally, before I re-spin: Mario's connector luminance v12 rewrites
> the same contrast and backlight dispatch as the .set_contrast prep
> patch. Should I base v2 on current drm-misc-next ahead of it, or wait
> for his series to land first? I'm not sure what's the proper etiquette.
>

I would say that you shouldn't wait for Mario's series. Since that affects
core helpers, it likely will take longer than yours. So Mario can rebase
if your series land first. Or could drop the ssd130x patch from his set
when merging and then we can land the change to this driver later.

If you rework as I mentioned, your patches should be ready to be merged.

> Thanks,
> Fabio/
>

-- 
Best regards,

Javier Martinez Canillas
Core Platforms
Red Hat
