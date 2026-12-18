Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797632465;
	b=nlTa04KYerRDy1nnKaWNRsxcJJ2jSgVSg1RWk+tdYsol7fQXQFWMv7cAQKi5Qx+vZyPo
	 EqCRFymk8ZYgg/RT/6dFySTPOZS36xTynP5B8jQgKg9m5s8xELCARS/5LEjBAWBa0QfLw
	 P0skZ/HvNRP/Li8WOsScxXYtAxnjjIXE2hgLrkntysxCORd9lix3WTcjvxziYavPB51SA
	 WdO8ZR0bs9sGnZG3/O+8oCXpWtAGh8UvUTVXBXKPVjMxDnglRy1JzCAYzMt56n78tkR/A
	 /Ch+bkJHSHCDeafTexim+Vb+ZSodDgP8fmK2kEPLtqUjKDzzq8MRnyQgwYH4WD0FvDw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797632465;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:MIME-Version:From:
	 In-Reply-To:References:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
	b=tRMRuI/XYO4duk7RFJEU0/f/bk/JlsPREQa+6YnMEOqO37fH/hv5ccSVMudV5djrYkLe
	 m0bcZ326UlVQVwwyuTqWZ7BAOn1MtOv+mkZ8irqY9a3QEclSDnOJ0MxNavJN59cb7BgXY
	 5Y9cjtAQWxWQfaE/oaMA0thg5b9ul7S6GadWLCkt68IxBp/Iy4je604gQOzDHN19FYbtv
	 dYSXhp3PuKhXp/7Y19PQYiFHVF5uEswrOeuqhsTC3Qw/l76aq2SUEn/N584iUpicf4f2A
	 2l11HeQdZiJw0BNFx2iU/V7ESjjNHamHHv1CaK4LWDyChEjkPB5IvKa8Rls9kvEQ5fg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="w/4XjuTi";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75E84606A32F
	for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 22:21:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 75E84606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=w/4XjuTi
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56b64846dbso269305366b.1
        for <devicetree@vger.kernel.org>; Fri, 18 Dec 2026 14:21:05 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797632464; cv=none;
        d=google.com; s=arc-20260327;
        b=rvKuwQdnIuJ/niINlsTQVsOSxGLOP4hrzWuT0pN6ZzKpGpqUIfCSui4l5yt704FPl/
         NtBSsf0GBUZq5LAqM+BrPiIja+RgG3gAPU7QC8JEEpAPvQAnMK/aa3PDuDCOpAeOGWxK
         hDsyb9niKjErZSekdel+8kVQtKoGutM2BVccyds5qTyCTrj2VEPBqiAAu6H/FIqUwjN7
         jAmms2ajz7Y9xd40AT/dsANQNu1JhLwYdkLx85djvZLVQpNSgTxr4tF0xz4WMuQbCBHz
         5kP7jUt4gPwFCNukbOpe5rh8bTxlqNnb0SS/N6CSLJh7w3Yiv7sjOUMuF+BX1S6AWeD4
         fnsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:references:in-reply-to:from
         :mime-version:dkim-signature;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        fh=1MrTf7L7R0msRRR6eaO3hdmMOv9OfzjcUDAEr2VmJck=;
        b=k9H6tPQibma1R8Xlon2BRTwJfti7DiIZB6Hj4ALqmk1w+ZCQXb3mLDIfB82gkCBc/v
         HbDB0H/8/qDKF2hXCa7NXGHtlK+oz/b8+acrT66bcqjTVZoWJaznWMHKvzPIp6sMw/5Q
         s7opGsngq6TBbMImjHYWGr5ElFUqTqrF0HK7r+dsYIjEvrMKQOeZcL00/pS2SY9ukLKM
         DkduA8ONE4os8TIAuQjDS62SYqAF5qTaCgkHf1alx1iALQwi2prmY6R7kzHNGeQhp5No
         U+wlIEUhp/H7eMTDUVWgyTmtmB8UPGzo0tvjWu16OKp/aDCsOzUexTB3LAoFGA7+AUBD
         ab/Q==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797632464; x=1798237264; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        b=w/4XjuTikWz+SdjTG7gOu3ko7JcXWmKr+qdXwO2m1WzPCeIOiGZCCGLgU+VyIMNJsd
         uP02O16zshAPHwL4uGL8XF8lR9BRMl+hHNeyMON9ZKakQzuDse9QlDkfKVtOc3zaRvU6
         34Ma24WSjCVXs4A2aNTvEvrqZgXeQv07r7lTlRRohNvdUKPvDZ933CIz1z2vy5X2Vic7
         /WrNONnxQYYI7N7UqXRcW2zE50qhV74pmDjcFBp3+PC2pNoH61XX+/fc5X4yapr94U1G
         t0vA7cW0sA5RMffgwurmnVkE66p/lwym2okyZwJtmfnYWQC5bfN6bMnKcOe+uiaqX1pz
         SLnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797632464; x=1798237264;
        h=content-type:cc:to:subject:message-id:date:references:in-reply-to
         :from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=HNQXvL9+y/pDlxbHqCYvNkK1HmAmZyXaCOZ3/RkCH7A=;
        b=reEgN5U1+n6ac6KG3RKZwUZH/BTKDvxY8hmmNQSLXzT3JWzJFax5VU0oZzS/bpR5sA
         pfuB7BBdb3hMBBfW+WnyP3uX4lMqP++ymBeQllCFEcc0jYC3VQ0Kt73+6n5+hmtOUq9Z
         aDlTYfwoID4fzgUGBi3ME2ClU4L8JFKPmdnldNsArd/yeOgYfNprmrBN+I3kmTtbR6Ne
         kKM0Z/gSqxD9nn9Dti89/cnGJ3CezGm196/jf+MPq3glUQFEV/gl5OKue80GAHVMxXlN
         XScTyabBdjJfaAqZFF3o6z3WNfyJkGbpPvnOvuumDb5xN+dyhzQpE1s5pHI1b/A4CTlF
         TqmA==
X-Gm-Message-State: AB4q+uHTsigW1WAdsOQTsiTzo2VOEb3XsafzxJWPNpUrQmvMLz+yK7QO
	7WN/ZJzXfjrPRN9cAlpuURxxJCZ8QRTg+Pwb0EyI8ExrH3dSoJIMBYelVqWOKYRpX/FsCnbkdKn
	UJeRwFLfo5lJQnAUp3dX+rnDK5evnJC4=
X-Gm-Gg: AZFdTZcvWm9XmVTY9p9Dhqn3DHNiwkoEQX0Tst37lgypDt9dOS+l/RjO8XsgXpb8ie6
	1EldIOyCFrgNEMTZuGcyj8ksE6oLLmCZ+T3LkXh1jlH+xRzthI1QM4sdHwgDBL+4XycJW8XxkZF
	aTO/UvqX2gsvnQvnXBVTrhjLXtAUVHysxDmgPS2TiEFECpGOCBVcqWwrMe/i7oKIh1U/XW7YPMZ
	aJtF/bgb6plrdes9vnsT5rOOPlgoiqQxjc/slI5XaS0A7muwVU56AqgZdU2+E3X2F35GeHL2R/U
	0PdWw6TGewsrpK465mYq6z9noRey85Q1O0kyYpkRjKLRFljOJXUnPAwPUAGJOU8due/ghdKUtQn
	1XD3MmBdzXVqoRIg+cswlmuXBuqjb9dYr77u9CJDGWGcvEMR1JEzOD0r8EDuL1yW/ErerITHuRJ
	V5n960/p5J6lSM90sqawDICWvxPEXmj9yUzdgIbV673wKu55MJ70OFM3fbVQyYxjEw+WWf
X-Received: by 2002:a17:907:3d4d:b0:c55:96c1:b1ec with SMTP id
 a640c23a62f3a-c5991458a4emr91744166b.16.1797632463712; Fri, 18 Dec 2026
 14:21:03 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Fri, 18 Dec 2026 14:21:02 -0800
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: tokenjunkielabs@gmail.com
In-Reply-To: <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
References: <CAJdSjCzo_ha-xSSHyekDxwHe8Q=F8O9vKGgZn9bZ1x2a2C1vdw@mail.gmail.com>
 <CAJdSjCyWiuMGQpHJmzyg3A6g=LxHzywfzbxrrEsoSjNPNRAQfQ@mail.gmail.com>
Date: Fri, 18 Dec 2026 14:21:02 -0800
X-Gm-Features: Aa3M54q8VvoXQ-aPxfBVIgXrRkMoBW1nVZ8UZY6bc-6KbRrZfcLbMkr2v1cdmF0
Message-ID: <CAJdSjCyhKPp8MgHGdScQhqdyAE-HP6veEQ8OD1PqHbtXLxd6Ww@mail.gmail.com>
Subject: [PATCH] dt: dt-extract-compatibles: prune all hidden directories
To: robh@kernel.org, saravanak@kernel.org
Cc: devicetree@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: multipart/mixed; boundary="0000000000006ff1170662efeca3"

--0000000000006ff1170662efeca3
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

The git-format patch is attached.

On Fri, 18 Dec 2026 14:17:19 -0800, tokenjunkielabs@gmail.com wrote:
> For credit, my GitHub account is https://github.com/woahwhattheheck.
>
> On Fri, 18 Dec 2026 14:14:06 -0800, tokenjunkielabs@gmail.com wrote:
> > The extractor removes hidden directories from the os.walk() directory l=
ist while iterating over it. When two hidden directories are adjacent, remo=
ving the first skips the second. The extractor can then report stale compat=
ible strings from the skipped directory.
> >
> > Filter the list in place so os.walk() prunes all hidden directories. Ex=
plicit file arguments and the existing symlink behavior are unchanged.
> >
> > Tested with CPython 3.12.16 and the in-tree leds-gpio.c from f9a8dc781b=
30. Two recursive CLI cases failed on stock; all five checks passed with th=
e patch. The controls cover visible recursion, explicit file input, and dir=
ectory symlinks. Python compilation and git apply --check also passed.
> >
> > Fixes: 8f51593cdcab ("dt: dt-extract-compatibles: Don't follow symlinks=
 when walking tree")
> >
> > diff --git a/scripts/dtc/dt-extract-compatibles b/scripts/dtc/dt-extrac=
t-compatibles
> > --- a/scripts/dtc/dt-extract-compatibles
> > +++ b/scripts/dtc/dt-extract-compatibles
> > @@ -98,9 +98,7 @@
> >  def glob_without_symlinks(root, glob):
> >  	for path, dirs, files in os.walk(root):
> >  		# Ignore hidden directories
> > -		for d in dirs:
> > -			if fnmatch.fnmatch(d, ".*"):
> > -				dirs.remove(d)
> > +		dirs[:] =3D [d for d in dirs if not d.startswith(".")]
> >  		for f in files:
> >  			if fnmatch.fnmatch(f, glob):
> >  				yield os.path.join(path, f)

--0000000000006ff1170662efeca3
Content-Type: application/octet-stream; 
	name="linux-dtc-prune-hidden-directories-tokenjunkielabs.patch"
Content-Disposition: attachment; 
	filename="linux-dtc-prune-hidden-directories-tokenjunkielabs.patch"
Content-Transfer-Encoding: base64
X-Attachment-Id: 2cdb95642196c0d1_0.1

RnJvbSA1Y2ZlYjVjNzc0MTJjZTZiMGFlNzQwMjhkNmNiY2ZhZDQ3YWViM2EzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBCcnljZSBNdWhsbmlja2VsIDx0b2tlbmp1bmtpZWxhYnNAZ21h
aWwuY29tPgpEYXRlOiBGcmksIDE4IERlYyAyMDI2IDE3OjE2OjQ2IC0wNTAwClN1YmplY3Q6IFtQ
QVRDSF0gZHQ6IGR0LWV4dHJhY3QtY29tcGF0aWJsZXM6IHBydW5lIGFsbCBoaWRkZW4gZGlyZWN0
b3JpZXMKClRoZSBleHRyYWN0b3IgcmVtb3ZlcyBlbnRyaWVzIGZyb20gdGhlIG9zLndhbGsoKSBk
aXJlY3RvcnkgbGlzdCB3aGlsZQppdGVyYXRpbmcgb3ZlciBpdC4gV2l0aCBhZGphY2VudCBoaWRk
ZW4gZGlyZWN0b3JpZXMsIHJlbW92aW5nIHRoZSBmaXJzdApza2lwcyB0aGUgc2Vjb25kIGFuZCBj
YW4gcmVwb3J0IHN0YWxlIGNvbXBhdGlibGUgc3RyaW5ncy4KCkZpbHRlciB0aGUgbGlzdCBpbiBw
bGFjZSBzbyBvcy53YWxrKCkgcHJ1bmVzIGV2ZXJ5IGhpZGRlbiBkaXJlY3RvcnkuCkV4cGxpY2l0
IGZpbGUgYXJndW1lbnRzIGFuZCBzeW1saW5rIGJlaGF2aW9yIGFyZSB1bmNoYW5nZWQuCgpGaXhl
czogOGY1MTU5M2NkY2FiICgiZHQ6IGR0LWV4dHJhY3QtY29tcGF0aWJsZXM6IERvbid0IGZvbGxv
dyBzeW1saW5rcyB3aGVuIHdhbGtpbmcgdHJlZSIpCi0tLQogc2NyaXB0cy9kdGMvZHQtZXh0cmFj
dC1jb21wYXRpYmxlcyB8IDQgKy0tLQogMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAz
IGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL3NjcmlwdHMvZHRjL2R0LWV4dHJhY3QtY29tcGF0
aWJsZXMgYi9zY3JpcHRzL2R0Yy9kdC1leHRyYWN0LWNvbXBhdGlibGVzCmluZGV4IDg3OTk5ZDcu
LmFiYzNmYjQgMTAwNzU1Ci0tLSBhL3NjcmlwdHMvZHRjL2R0LWV4dHJhY3QtY29tcGF0aWJsZXMK
KysrIGIvc2NyaXB0cy9kdGMvZHQtZXh0cmFjdC1jb21wYXRpYmxlcwpAQCAtOTgsOSArOTgsNyBA
QCBkZWYgcHJpbnRfY29tcGF0KGZpbGVuYW1lLCBjb21wYXRpYmxlcyk6CiBkZWYgZ2xvYl93aXRo
b3V0X3N5bWxpbmtzKHJvb3QsIGdsb2IpOgogCWZvciBwYXRoLCBkaXJzLCBmaWxlcyBpbiBvcy53
YWxrKHJvb3QpOgogCQkjIElnbm9yZSBoaWRkZW4gZGlyZWN0b3JpZXMKLQkJZm9yIGQgaW4gZGly
czoKLQkJCWlmIGZubWF0Y2guZm5tYXRjaChkLCAiLioiKToKLQkJCQlkaXJzLnJlbW92ZShkKQor
CQlkaXJzWzpdID0gW2QgZm9yIGQgaW4gZGlycyBpZiBub3QgZC5zdGFydHN3aXRoKCIuIildCiAJ
CWZvciBmIGluIGZpbGVzOgogCQkJaWYgZm5tYXRjaC5mbm1hdGNoKGYsIGdsb2IpOgogCQkJCXlp
ZWxkIG9zLnBhdGguam9pbihwYXRoLCBmKQo=
--0000000000006ff1170662efeca3--
