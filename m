Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796198597;
	b=xPFIVAu9jckR1HzutVlXQ7fa3XvTV+u+xapWWHliFsgCbWdaaNpnzqtpxmtTLcqhnsz2
	 EMu1ipAT4PvsBYPbcfEiYdOrEjK24Vq+lTnRLc+21UZkliZtyNq7o4Xr/ewDR9yrlZ9IB
	 updUxgoXp3F0flf8iOdTrGfwioLc9WhnIBqQyPQFXCkFhIBsVH/5fbzKi9NZdV/DOXWDN
	 m2WsomLUOHiMf7ibzqiLBjIvdzamD50ooUZeDR8ZWPNkgozMhfrIAFwmU5JTB0CRASIaT
	 zJlaYqkf53tr8hncM/AUOpB4yQeYrL2RbY6hCEABHcDIVCWW3OFeUJVwuQdX77qfQ/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796198597;
	h=DMARC-Filter:Received:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Received:
	 X-Forwarded-Encrypted:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type;
	bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
	b=06VlVWH7OmqNgh26rMpsvorAkv6jGv349Y9f4WtBGLGh4FfraeQKlQtzRC0y9ljSwTTu
	 V8NdZmVop/AsRdQyKFQnzzmeVBvs6OGyFXv+hjWYiDSTyT3EHAFHxeXRCJBKNxNPivWzi
	 ZmUq+PcAbqK/9wAZNaJvGtVX7yRreGH3h/y1KlS44bmS8ZbnI7LxgqQpHiRh07rdT1EHc
	 0KMZ3pFgVNzTbyNjemna+9lSrqUNM75QNeye+ee94CbZA4hZS5i4PigcAVx7z9kE4ucbd
	 FuVeXypVe+xrPMdfPJ7+GYk/UrkJhZtMJGkmMIplYPBwPRIZblJDE6ZVHeHaE0ZTJJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=telaak.dev;
	spf=pass smtp.mailfrom=gmail.com;
	arc=none smtp.remote-ip=209.85.210.172
Received: from mail-pf1-f172.google.com (mail-pf1-f172.google.com [209.85.210.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A4BD606A31A
	for <devicetree@vger.kernel.org>; Wed,  2 Dec 2026 08:03:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A4BD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=telaak.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Received: by mail-pf1-f172.google.com with SMTP id d2e1a72fcca58-8b5e5e64494so6828054b3a.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:03:17 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796198597; x=1796803397;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=2RHl7843wY7DWqQhSGuz7ypAo8GgYXCWtgufopXJ1PM=;
        b=b4oazjulNAZBhmFf1URQkh4yKFokcJxAsoE1F43/TO8255bfJKtKedeoreqMZWLpB/
         g4OGoNQVDB1E4inmKKayoF2r/9EzdIg/vuTZxOyF/JV0PcKvBM20oOOWQXXCAfEAjEVJ
         eq54w4KzUnVPWx7sk3xe50Qrbio7XwcRQ9YuWp2/qKf+AuykarDPIh4RDPR8tBSqajwu
         aCdfx1f1KibcjRKE3a6g92Ue7NtYUVzc8efPtmxjst321bMjCBxh4SXsomtlafOx6O9K
         guRmo2j3r4o8KrFSB2j1TUuGgz3H6YIQZt+VJFWXKUFdY0X1JrrSjUFiDLZG745P65ii
         qugA==
X-Forwarded-Encrypted: i=1; AL+hErGWCFI3hbnKCWg4j/tkOOaw9un2MLcyE8JNsYDVS6aZMkbha5NKeBW+PZAjz0C9gZO3dSs4l4Rhuj+n@vger.kernel.org
X-Gm-Message-State: APuU4Z/qFwWdbCLxsUgyA3aOkNQub82/G1O2D1cxNiulRNbcfk2819zU
	XXL/pkG2gBUZ/7jZCK/CNz0a4U5RO3irshKqzac+BqL43FdqKe7jHH4keyr9K1Ba
X-Gm-Gg: AZFdTZftzmnHwgBVaeuInetRkt31B/5z8ONMShP25CiEF092nxjEfX9xfeSJ6N1zAWF
	kdiqHFhmBp/yYK/yWcHOxSOGV20nJnnsnsU42P8xq7C+s8HdzKx7x2vdRjUXHo0YNFljuM/vn4K
	NyPW/xd7ubCOKcVJmn3Wwh6T+dOuGv6urPAtvnDuqNnnbyl3lzdH9tmlCLVhl/GqiQcTV0fj4uF
	IHVSOYff1bDrSIk51X2X2b1kpmu5HCMkEofhWVdz5mPokUqovJAK+4gt++K5ACXWMcYBowoylOK
	/zIwoYN+P/Wh9xg9mIcfMCuW/gTfrHdHkLsoAIIYLCFc+wIyyfvactv+DkG2UUOMRUUtk9EENl+
	g5Gg2LZmeGaOcDkjVm09mAeQjj1STXlgdAEFukIVCcB6XgtSaWMi2xt6xAzbQoQe6Zc1Qb5+Hia
	ot9a0iw0j+VYX4IIkGN2O8jZC/2tNrzPKBt5OWn4a3ZaUCgC4b0glBx9HN8Y1+A6TkYKb6r5oMC
	T/cO1mVtavyLlTE+K1dPdHDGozlRjxYihQSNJnkZqXscTD/w8FC5NTqEgsb7Q2v8fFqDH9DlPkR
	rD+13f0QEpje8u7kwETLZzE3Mrt1bgY0RJbieKMeNNCkaIUKhu0XZHyKA5eoSNzVS0iCHH8XpBH
	jaf1ejjBIy6fPOyXSxkU72pjF0TPbvHOvS1RgKXTimR/lNeMxcg==
X-Received: by 2002:a05:6a00:2345:b0:878:3538:8f7d with SMTP id d2e1a72fcca58-8c87cc42712mr39448589b3a.43.1796198596710;
        Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: from mail-dy1-f173.google.com (mail-dy1-f173.google.com. [74.125.82.173])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4c43bsm20794932b3a.26.2026.12.02.00.03.16
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Wed, 02 Dec 2026 00:03:16 -0800 (PST)
Received: by mail-dy1-f173.google.com with SMTP id 5a478bee46e88-386bd881d39so7434398eec.1
        for <devicetree@vger.kernel.org>; Wed, 02 Dec 2026 00:03:16 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErGo4JOsaTHYm127VcbCEeoZFSBjzSwuE0Ne9I00/Ls+pR9QlEc5F2650BCsQ9ly8PfX7zley3xqZ0F/@vger.kernel.org
X-Received: by 2002:a05:7301:4284:b0:382:1aea:c21d with SMTP id
 5a478bee46e88-3857191bcf7mr39746189eec.41.1796198595483; Wed, 02 Dec 2026
 00:03:15 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201-e1000-phylink-v1-0-21e6f1c816a0@telaak.dev>
 <20261201-e1000-phylink-v1-2-21e6f1c816a0@telaak.dev> <sashiko-outbox-245054@kernel.org>
In-Reply-To: <sashiko-outbox-245054@kernel.org>
From: Joseph Telaak <joseph@telaak.dev>
Date: Wed, 2 Dec 2026 03:03:04 -0500
X-Gmail-Original-Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
X-Gm-Features: Aa3M54rEZqhtSOuUKWDPsxQXMnu2MgNydtWo5g9HTPNrtKCIpSP330WqhSCnbN4
Message-ID: <CAPY4CJ4aYotbbuKPP8h=fS89oNryx14e2fK_9DLd7vhN9SHTrA@mail.gmail.com>
Subject: Re: [PATCH iwl-next 2/4] e1000: use phylink for a CE4100 fixed link
To: sashiko-reviews@lists.linux.dev
Cc: intel-wired-lan@lists.osuosl.org, devicetree@vger.kernel.org, 
	robh@kernel.org, conor+dt@kernel.org
Content-Type: text/plain; charset="UTF-8"

On Wed, Dec 02, 2026 at 07:21:51AM +0000, sashiko-bot@kernel.org wrote:
> Can e1000_mac_link_up() race with e1000_down() and re-enable E1000_TCTL_EN
> while the adapter is being brought down?

Yes. The MAC reset later in e1000_down() takes phylink_lock and clears
TCTL again before the rings are cleaned, but frames already on the ring
can still go out during teardown. v2 will clear TCTL_EN under
phylink_lock in e1000_down(), and link-up will enable TX only while a
flag that e1000_down() clears in the same section is set. It no longer
tests __E1000_DOWN, which e1000_down() sets only after the IRQs are off.

> This problem wasn't introduced by this patch, but skipping
> cancel_work_sync(&adapter->reset_task) when __E1000_RESETTING is set
> [1] allows e1000_remove() to call free_netdev() while
> adapter->reset_task is still running or pending, causing a use-after-free in
> e1000_reset_task().

That one predates this series and is not specific to the CE4100, so I
will keep it out of this series.

Thanks,
Joseph
