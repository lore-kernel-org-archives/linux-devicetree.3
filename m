Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797676174;
	b=UtZ4EXJ09FdSVmN6rP6dxkGOf6GV3MO02r6VlEvMi+ugdBU0LU6KtByK9kLJqEBrOz7f
	 7px3f7RjADEfmqjpa30TeCfxzH9KFoI1WFo66004rXQk1UawNd4E4bLNkVDDdulejoRT/
	 sGS/5xf0brH/PKAvQwIADzmxusLtqJpcgq74jZ2wVuY10flYogkRfNGTkaerTMbqjTI0R
	 abDUaagCInYP2oFUiOC5XjA0JqCEImvWe9QsQ18m3VsSlSPCLdAqYmHnroOQeOfa+XNw5
	 dwBtpL6YzMasHJ32HXYzG9TWlYW17c2q+r85+HmysS0fb91SM8q2Xc7dsNn7ZSjmhYA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797676174;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
	b=DqOhWvr/5ts7pcI+MkNinFLlroht8Y3q2BQpS9r0tQy5fRy6QKNCoUhl/meIMB/mh/sR
	 IbmcHVO82B4z7i7O+YINnIJq9WOUBOvns4aROXVtcuxYOHLTDSDymv7DGlhUREXdS+TPE
	 qmBHW2JmnwG24Nq+xjDMQ+qzgvl8TNRdlKb8lg1WR6UObWrLCnSjaJpFXohXdbQeidQG5
	 Toceb86GnyyvLKwuabTOSXHPeNtwLx8vz2Q4S11AR8ljbuUUmYlNn0ghvJrUkwNsvqh+9
	 mIFyMaf45EOxcqhBKyuYqq9Uu+0SmOVjj9tbHWjq8Iy4p8FqIdgwH+q1Ly+HqjAommw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua3Aiuzr;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0674E606A331
	for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 10:29:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0674E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ua3Aiuzr
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cd61cef87f1so1192300a12.0
        for <devicetree@vger.kernel.org>; Sat, 19 Dec 2026 02:29:33 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797676173; cv=none;
        d=google.com; s=arc-20260327;
        b=N0Z/Io0T63+Ie7bXGDIvxNh/jbRzZCaSa68ncgEQAr7A5UUzRLEdGgvvyz/tJeBA7V
         fduLBUldX+dgkuMkz1xyOezIeftPOIG4yClABUg/mXbGITw/uMVI8Ld9g58stjTzuoFX
         y36wIR2qGCCacWnNNV7j+opDwBBQgd9ykdMzkuaSuw8gtNthXGLJd958ttG4RlQRNpRi
         BxaSmxAbQ2xSIWnGrnGmD9cMtjkkLihza2ApuL8AqPB69TUEKBFvdLFLu5BcgVc038Oc
         lqkI/ReBoy6rTqKHUGOyVDfLaCKw0WPlv8zTDRM+z0vV231TKFM/KVY6fVVsQeaXmJ9g
         2XEw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        fh=aAGTrbWCRanriU5n6/Mwc1vKg7DkslgBQ9rXLyj+MKw=;
        b=qijqaBaNli2PT97aUKUTuIagEGVKmajvjMZRljB5WhYJkGP1JeYhzwce5cy4EQEYPb
         lrb9OwG9qLjkfCIOWJ/iYag8DCfRxxaYFozRn5sGXB4nnETOCtTTpOFBFKZwsOiawkvu
         biGYUh7yBRvRMT6ha94x46avqzdQVQGzzUeECCp9MPMW/00jlJIH9n0GplImTzV7//dZ
         9IMxEhF250/yHr11ZHXkzGWjfCowp93uJ8iL5adXV8H4o9CxJ+/0gR2j8jcj5vnaKVRp
         2KKqDN2fYyi8I7+/7ztn19BggMQbWPqKoXHQrFZdPq+KXAZKodY2liqrf9CjTS4OtKVH
         Yzxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797676173; x=1798280973; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=Ua3AiuzrlEf6+4BHmn33gNMaT69a3a0R/d81AHEjO0S/uiT/3RMUN9+Htvl+0ijvW6
         23FLkO6SKmBlldq5BPevetXp2sgQLMyOyasU/u+c1WUaeOivBxaH82Jkuy4mYfVBrXur
         cRXzTJ6/Hbh0UdSbZTCiv++/VWY/MWsCp2VxHs19muhg8wuv5C0kzIMAEFdRWsPs5ck7
         tkkODdhZpdWNe7YwM9DFbtZNdmfIgtfTq06wiCUzWeX3Wo6o7uZ5vaMOWdvITHb8ET47
         99WaHq+l2xU8hMFhrYyVUDyOtREykZIQCj8lf13Enw94GToNJgCloePhpgUwEyeQSgK+
         njbA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797676173; x=1798280973;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mD1jpAe1jd5B1U6cTXfnTJMP9gRLTuKT/Jr+VfppIgk=;
        b=v4XPkDUe59/iBjKeF1a/V59WLRmJlMGoEbtZDKkXhAUtKc6GCLde90UBpy8kCUrpNf
         fOM4aZcpGgYW8ELqXOVIbqY+SwAyUI/fAR0nSJAJryrz0xgv8bly9BFkWiT0Isxnqs7f
         VRUmM7+PZ+4qrURb/OlUWYb5hSSTTAaGLho+Lx37H4iCxg8CvSoeHdeLRRKnGa9j8bSL
         /Qlzjo4wu+BfBDEX59Ds9LnFYQBvMthSVMwaLCGfFfbJDZcmX213tIwXxjdxkKzo20nh
         CsqYMbNXlbu1Chs4sjkIAotILoiryW5UcHbWiiKOC9D9UcCL/OTnPEzu4EnMd33YBHF2
         +YKw==
X-Forwarded-Encrypted: i=1; AL+hErGlZOxOc4oBbzg+LgkVmIcP788Tcz3jW3JoYWKk2xk7P47oHSoFgXg2XxdSRqQcoPEEKidpDt2V/AOk@vger.kernel.org
X-Gm-Message-State: AB4q+uFG7dmN3zEMeEO1+PYVt/vhZoMjNwCi5jYkyITLdFMeZT0RtFau
	bWOX1eVbhQE8/S0hnQbnTXFGguzu5J+uCDbUFAJAjbmZLn14r/3XE+IMks1B28WWGOSaNE9tMOZ
	ASPO3tunGP2tYwEFd2dTuPl/rHkkVtDg=
X-Gm-Gg: AZFdTZflUsxTHV4jj6rSMt1ywrw55YSD6jUykUR+ZKSNeyBVvcQAxSoIbn/ieI9rCRb
	sctfrU/ZMlJ/y+kkuAqBsyV1PpvsrXRfG/HrgvU0LSwa4XwHee/+L4ArzxCDZ/b/0Z70TaOoBu/
	8EUhj4fQ2Z0cMSySaGQM9mA6c6lDPUP4eITK6KuPLR1Zuvu/Gw1sxbZeGhRb6yVV0iUZNxZRrIV
	8aYunLuftFdeW+QhIhDPJ9Ug2+jw0xrTqZLl/ZZhVoJpop56T8+65RAPdl32ooU0YWtxrXZY50f
	8oRjj7+Ebg5CZS+zxTKdtIPHw5NMKSaMXb8x4kz1RtfazeM0jaXWculKxNpCVP0VIYze1SEqxvw
	vHKRUWAAR+5VUKmA5fC2aM4LHSoWS6j+uRsQDOGhbL2Ca3NvYtBibOozDd8/i0IDK4BNyqauzkg
	R0cjPiLd9nYAcyNymSuEzmqjgFSs9JyfxSJ6wVrVNqq9qNVPtzDfPZPWCMvPHcDrOr4HSR4zjYQ
	A==
X-Received: by 2002:a05:6a21:e097:b0:3e2:9187:4679 with SMTP id
 adf61e73a8af0-42cb748d869mr1282296637.53.1797676173263; Sat, 19 Dec 2026
 02:29:33 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261216102159.1434-1-kazuruuni@gmail.com> <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
In-Reply-To: <CAL_Jsq+3MBrU14r+Zr1XvvqHc_0nSR-+sAPWCQ0q-7xree9L2w@mail.gmail.com>
From: Seke Kazuru <kazuruuni@gmail.com>
Date: Sat, 19 Dec 2026 12:28:57 +0200
X-Gm-Features: Aa3M54pAY61HigwpMaPzlyTs49CNynu-t6nJfulZxa4Oq83logubArKo4gkt3KA
Message-ID: <CAJATrkyeXgE3Ghqv381xzv-Sj846pB9eet=b7YF_m0eyB0Pf9A@mail.gmail.com>
Subject: Re: [PATCH] kho: restore the linux,kho-scratch device tree property name
To: Rob Herring <robh@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>, Pasha Tatashin <pasha.tatashin@soleen.com>, 
	Pratyush Yadav <pratyush@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
	Alexander Graf <graf@amazon.com>, Chen Pei <cp0613@linux.alibaba.com>, kexec@lists.infradead.org, 
	linux-mm@kvack.org, devicetree@vger.kernel.org, 
	linux-riscv@lists.infradead.org, regressions@lists.linux.dev, 
	linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Rob,

Thanks for the reply.

No. I do not know of production users, and I missed that part of the
review. Could you point me to it?

What I would still raise is that the failure is silent. The new kernel
finds linux,kho-fdt, does not find the range, and returns from
early_init_dt_check_kho() with no message, so the preserved state is
gone and nothing in the log says why. When the KHO compatible strings
differ, KHO does say so ("handover FDT ... is incompatible") and
disables revival.

If compatibility is not wanted, would a v2 that keeps the new name and
only adds a pr_warn() for linux,kho-fdt without linux,kho-bootmem be
acceptable?

Thanks,
Seke

On Thu, Dec 17, 2026 at 5:02=E2=80=AFPM Rob Herring <robh@kernel.org> wrote=
:
>
> On Wed, Dec 16, 2026 at 4:22=E2=80=AFAM Seke Kazuru <kazuruuni@gmail.com>=
 wrote:
> >
> > Commit 8ebd2eb87f50 ("kho: rename KHO scratch to KHO bootmem") also
> > renamed the /chosen property that carries the KHO boot memory range,
> > from "linux,kho-scratch" to "linux,kho-bootmem". The writer
> > (drivers/of/kexec.c) and the reader (drivers/of/fdt.c) were changed
> > together, so a kernel only finds the range when the previous kernel
> > uses the same name.
> >
> > The property is part of the handover between two different kernels.
> > A v7.3 kernel writes "linux,kho-scratch". v7.4-rc7 looks only for
> > "linux,kho-bootmem", does not find it, and early_init_dt_check_kho()
> > returns without calling kho_populate(). The new kernel then boots as
> > if from a cold boot, and the preserved state is lost without a
> > message. A kexec from v7.4-rc7 back to v7.3 fails in the same way.
> > The KHO and LUO compatible strings are equal in both kernels, so
> > nothing refuses the pair. x86 is not affected, since it passes the
> > range in setup_data.
> >
> > The /chosen binding in dt-schema documents "linux,kho-scratch", and
> > no released kernel writes "linux,kho-bootmem". Restore the old name in
> > both places, with a comment so that the name is not changed again. The
> > rest of the rename stays.
> >
> > Tested on QEMU arm64 (virt) with the liveupdate selftest
> > luo_kexec_simple: with this patch the preserved session is retrieved
> > after a kexec from v7.3.8 into v7.4-rc7 and back; without it, neither
> > direction retrieves it.
> >
> > The fault was found with a cross-version live update test harness
> > written for an ongoing study. The harness, this patch and its
> > changelog were prepared with an AI coding assistant (Claude Code,
> > Anthropic) and reviewed by the submitter.
>
> The incompatibility was discussed during review of the rename and it
> was a conscious decision that compatibility was not needed. Are you
> saying that was wrong and there's real users in production?
>
> Rob
