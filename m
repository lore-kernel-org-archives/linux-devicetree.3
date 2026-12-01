Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796150642;
	b=A0b02M+NfnR0ekPJdnmvuSt/zUFfnen20dDPDwP/TAgs4QsYdZj6LNpNFb68/uljjSTs
	 FqC+pmWE9UEEgbRLVw/li6TzhDpz0IFfcvSwlECIiP9YKTWbp/EhGU+XcCsoIqRQxYo4Q
	 DA9qqav2cyZ6dax9ZFPpkMEtzVO2te4oSDB7I0FP2BKPiqRSx4Gf2jQXr4GgU+HkF02I9
	 rViED+1ZUd7b2u8DWz+2Qd1dWBtu8tpNdix6QfHd21oYPoL60KspMb5ALUpmA0r0/cpDt
	 2y4t4XNWjyCMbOwON8kFNGxXr8FqYzqhyts+TEteE3a8vyMWt5dkhKfRZ5GJlVQE4XA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796150642;
	h=Received:DKIM-Signature:Received:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:Message-ID:
	 Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=rX8c1IeMeuPyzv+srd/O1twGjHsLr6j2ySNvMFQJHqI=;
	b=xpK0C5BblwQlYiuiEe/eUTz/ynIc1eE4Mco2SQGfOSyBQBxlORLJP4iUfp/k6ZuphBeq
	 M0vl/vfqRogS1aXUrn6USuiF9/jofG1yCuYrxToXatUucYfpEDXWq9z1kjlrwNAsUKkwo
	 j2ApsTZ2GvNFfmWyShdBRiwnDwPdWFz2qEYdogav90FnxQGnVyhvzqulBXvVUifNmNFvx
	 Md0RKozZ8MBTU9kuecGbPoeT0NmuSjRv4Go1aZ1NpkrC/5T/WeUNL0jeQ6BQX+CJbsD62
	 bvkQKnjhHcfl2LAJA7OdvuAAUc2vXqRD5Szu3AiTQlyQTtUObRWjCQ1a5xF+dJqD5FA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty31Moqa;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A550606A31A
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:44:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ty31Moqa
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40BF71F00893
	for <devicetree@vger.kernel.org>; Tue,  1 Dec 2026 18:44:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796150642;
	bh=rX8c1IeMeuPyzv+srd/O1twGjHsLr6j2ySNvMFQJHqI=;
	h=References:In-Reply-To:From:Date:Subject:To:Cc;
	b=Ty31Moqaws0julo2V9ec9H4qRCee7Su0SJ2GWnVupL6qQb466H5sskFmBv7Yw374o
	 VZI8HsIed42Jb5U/QF1kgnjXvmxKbksq9eIdDQtm7PEmTfhZdu6p+5M8o520FDqg+3
	 7UwBFS6FThxEXB6HNfc3cJNXNqwAQqsWIQXmKmW/g+VC0IAy1LBY3lFMHV2xB0+4en
	 lNVHBymfNV4gDjYwO1k2WvTJ8OxMxdXzCuGolyXEF6FYNhk6Mi+hRBD7vtmq1wPGfz
	 /NsTaqxxdO9z9+XRN8tRrtaO4D+5Q7xYU720rKsK6SD1n+rxwNkO1ifj4DjFU24aUC
	 4e7zW9f/OsibA==
Received: by mail-lf1-f53.google.com with SMTP id 2adb3069b0e04-5bfbc67991cso8404606e87.0
        for <devicetree@vger.kernel.org>; Tue, 01 Dec 2026 10:44:02 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErEndVFmTwMHWcjrvuniGK2Liwf2Oigq1u4slglIzewtpmUdrppvfyoVx1G2NknAi5xZ2WHkc2vRVOXu@vger.kernel.org
X-Gm-Message-State: APuU4Z9mawdSmb3xaxYNKMANePuhDpYYWheSMtAP/xM+FtYusB7mM+j3
	CLu6pxyXMHVBDONdbaWQ3Wz5fFunCnc0291ALToaajtHW2ZrfUcWK1JmFzVXXIvGeXvgynCjPxD
	yrStAeB316X2+B6GJFhWBwrxJYR/GQks=
X-Received: by 2002:a05:6512:6d2:b0:5c1:57c4:a756 with SMTP id
 2adb3069b0e04-5c1bc67ecfcmr11061633e87.9.1796150641117; Tue, 01 Dec 2026
 10:44:01 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261116-ux500-timer-twd-binding-v1-1-58099a54a440@kernel.org>
 <CAD++jLma2AZstGAAmCHRFouwC7fNQB5d3=LTjx42fSQBKsHDOQ@mail.gmail.com> <bb32fe8f-0fa1-464e-9818-b71799a4db90@oss.qualcomm.com>
In-Reply-To: <bb32fe8f-0fa1-464e-9818-b71799a4db90@oss.qualcomm.com>
From: Linus Walleij <linusw@kernel.org>
Date: Tue, 1 Dec 2026 19:43:47 +0100
X-Gmail-Original-Message-ID: <CAD++jLkjvQ8pAEnXBpPoYLBhvx2LuAkJDt_MfbLoeSRTwee+rw@mail.gmail.com>
X-Gm-Features: Aa3M54qiZrSd8AgZjim5o_x8-l9WogBEUnUcA64KqBn6alunoc1lzqCSKBnERr4
Message-ID: <CAD++jLkjvQ8pAEnXBpPoYLBhvx2LuAkJDt_MfbLoeSRTwee+rw@mail.gmail.com>
Subject: Re: [PATCH] dt-bindings: timer: arm,twd-timer: Allow power domains
To: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
Cc: Rob Herring <robh@kernel.org>, linux-kernel@vger.kernel.org, 
	devicetree@vger.kernel.org, Ulf Hansson <ulfh@kernel.org>, linux-pm@vger.kernel.org, 
	Daniel Lezcano <daniel.lezcano@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
	Conor Dooley <conor+dt@kernel.org>, Thomas Gleixner <tglx@kernel.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Nov 27, 2026 at 12:33=E2=80=AFPM Daniel Lezcano
<daniel.lezcano@oss.qualcomm.com> wrote:

> I can pick it

Thanks Daniel, much appreciated!

Yours,
Linus Walleij
