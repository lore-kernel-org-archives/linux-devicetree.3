Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796749678;
	b=Pr8VYJiQ74Q2AjBUim8nafHohh/9X1z5isub+z+nDpHVmXswxngnCPyPfUUg3b0/cMiK
	 vdJq4zYL7turyt1g7vtrjgxWlPaApG1Ct6vbk5NCXd7ARg5JCVV/mmUxEFXi7NfDRXhO6
	 YM/A/ruz9N7EhID9mWyuIjvG1pogd6L1Mcaz7P7iYvzm9fM0laZzwyU3AyDmiL3GoLLiI
	 20MTvEWXFE65wfTYTx0nQf6Qn45lzcM8NBQ+YQmLUpMmJnbLCh2o5qeCHDRt9HsH5Haxc
	 CzFiAN1TovfdvdEre24qixW7laThaHz/Rp3NqKlQB6MCoNdsPexDJFs5tQaB/iTZV/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796749678;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:X-Forwarded-Encrypted:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gmail-Original-Message-ID:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
	b=1esfWesZ55biUsRYfYlIGvZOfA7hY3BMenoIJMkaVozwgNMELnIOnz0HBkAp7pR0Lil+
	 l5dOLg/SU3/XpanizZh64sNcgTVuyjmEvBR0elWSHEsZgG02A6etdr7AHmyRvBidgb1nv
	 wtjFqUQjUgPQ0Fwt1gOQMPEwxznQ/AwsJ8SgaiPVhfJP+A8aj4tMz8J+zRL0RVInr6lGt
	 aajNAmbqNAX8FS4ZdOVGYNy68AuIfXeuBbBSudGz59x0thEaxsKX5YH7M2FUzWPd8op6T
	 1afqukZrutTMpD8jZJhtdL85c5HNlcm5tB/pKxiesRBWtXhFxBXW5oKRxSisvztMHjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=chromium.org;
	spf=pass smtp.mailfrom=chromium.org;
	dkim=pass header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VjUSV3JX;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A071606A333
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 17:07:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A071606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=chromium.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=chromium.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=chromium.org header.i=@chromium.org header.a=rsa-sha256 header.s=google header.b=VjUSV3JX
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so199965966b.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:07:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=chromium.org; s=google; t=1796749677; x=1797354477; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=VjUSV3JX9uo4dqp6rzwtwIZocLzUHr/O2TUpO7BiQhRttz554OF7RN5zlQPPozk8Lx
         Faxl9H7Hu2mXNJ2i4lMSBaz12Hyf0z72IM4VostK1zf7UgjflGWTnzlZYKepYc+S8rFh
         iis2ZKWrbxjIMj8X/TuLK4w3zCROgDqoxo7gM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796749677; x=1797354477;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=3ZjnA5Ro/JSOrfp4gCKplrEfGIH2IMPqZT+mFRFX/UY=;
        b=M8V0bLWo6acdB8ZAW5t6fR/+aQ3TpWguOTbhRZ0O+zO8fEdfGhcAu/bCFDWGTPGx+z
         h9GYxfm0Fm+HSqYQh/kxjEwqfqJ35T63rl+14uGlLoV9gmAVz+5zgSlhXec2QnDU59o+
         2Nf9/XTqfUDV2JaGuEJJvTQLMnCA4e/FgkTt9ZRmD8PBy+kDNKnCwaV5VasX00RU1C3L
         p6JVMoQVr/PU1hkfl2iBCU+QuISyTASVQ+kIn6K4+KU4cbELNab6PNpkxEcasQ+Rgx0n
         3LESTblTuCKK6y/IJhe+uDddxUoAJILWxmVMa+REBsEjdfPiQBCp6ldLgnitdinWu/9q
         Qdjg==
X-Forwarded-Encrypted: i=1; AL+hErHGY9HbqepQEKOSR3YZECX4bKhOVz9ksmlJm7NzD7rfW0Ll05rW7CoV1iArBrqb2jMs+RxGhCVkPhQ1@vger.kernel.org
X-Gm-Message-State: APuU4Z/kN2Msgp5s9xYu2eDRPajflw63ib5AXJZFy0SzVqi8R9rBzSWA
	WE/EuzqGymC+WVP3LCmN5ym21JPHkBp00A0IzR1fBXjveot0BSQbrcs5QddWJP+QygYvE0Tcl+X
	8Q6N6uu5B
X-Gm-Gg: AZFdTZeZGt18y4Y+f9ZuHwBuv+GiTlOXmNi5fZWEENOvX8sZKNspuNQElFWuYnAwOZi
	sT62ODKDBfQluoKk8Wx4TXHiEd15eQeHMdzpDWCqd2USrVpBtPO3K8hW/7v43i81CQCAjtwIaMP
	BOhLGo3psfOj0h3vUgIV3O5mB6pkWAdN0RLG8PegeHBKNjwWZSzvtAiKIZmKRpF/x6LtR+bAo8h
	d1qewbdI+4YXdInq5pjj1JZ1e8nV8C6OCRBCj/0pAHnK1SQkrupIRJh21MuKWibSwj0QkK3etQw
	8CrpN+LlqEwmnawXVVlnZvgDP5MtEgmocukDNG7436ZvzASjIxgxcJiANXbxFAzUE2FWoQbUoUU
	+X8EHQkykruUjke+K3vtc1PW7oM3iBftg19TV7OPXlL9H0fuIyZzqBEIjr7NHrQKrlcDd/FnsB5
	27zRoqG6FeK9jfCNq5lUZdSMP5AfHtQ0p9LL6S+Lt15cWvczazuMPxoTAqNNgv+t8l41HQYBXFH
	7kNALNk73b/8sLBr+4GiNCJX0XRVOOmHEfNAkaK3R0mEdppNlPYI6L1Yg0K2u/EXo45t0TXdDfP
	BEKBYaN+WFDW4cfk4zOWMnwojewlJqWAW/blamklMFEIyd7RBzHayO02aFBrvojHdFo=
X-Received: by 2002:a05:6938:a08c:20b0:c2e:8eb7:53dd with SMTP id a640c23a62f3a-c5596202583mr8840366b.42.1796749676596;
        Tue, 08 Dec 2026 09:07:56 -0800 (PST)
Received: from mail-wr1-f53.google.com (mail-wr1-f53.google.com. [209.85.221.53])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b2baac1sm543583066b.1.2026.12.08.09.07.55
        for <devicetree@vger.kernel.org>
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Tue, 08 Dec 2026 09:07:55 -0800 (PST)
Received: by mail-wr1-f53.google.com with SMTP id ffacd0b85a97d-490d59c3f0aso49837f8f.1
        for <devicetree@vger.kernel.org>; Tue, 08 Dec 2026 09:07:55 -0800 (PST)
X-Forwarded-Encrypted: i=1; AL+hErG4AiQYXKEuQMiL5NyjhTUCGo/g0MktpvowQbgB4VQlsDqqnje5vJxSK7J5J7ZTGfRKG9lYA3jhswy9@vger.kernel.org
X-Received: by 2002:a05:6000:18a4:b0:48f:bcbf:26fc with SMTP id
 ffacd0b85a97d-4d1ecced498mr30253774f8f.53.1796749674039; Tue, 08 Dec 2026
 09:07:54 -0800 (PST)
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261207221902.1761867-1-dianders@chromium.org>
 <20261207141749.v3.3.Ia186a29119b4b5c409815b755e0c2c3965b0495f@changeid> <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
In-Reply-To: <14ece239-497a-49ce-8d95-d789432aa142@linaro.org>
From: Doug Anderson <dianders@chromium.org>
Date: Tue, 8 Dec 2026 09:07:42 -0800
X-Gmail-Original-Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
X-Gm-Features: Aa3M54p2T5SZhAn7Allkfx8RJTsypZH-y76L5PP-Ms6yZN_hcYJ5QijOApscEwk
Message-ID: <CAD=FV=UNvwncoGxBEAk4SXw7oFhDSOCGV0UvbVihZd4e1EH7RQ@mail.gmail.com>
Subject: Re: [PATCH v3 3/4] dt-bindings: mailbox: goog-mba: Add goog-mba
 mailbox bindings
To: Tudor Ambarus <tudor.ambarus@linaro.org>
Cc: Jassi Brar <jassisinghbrar@gmail.com>, Lucas Wei <lucaswei@google.com>, 
	Joonwon Kang <joonwonkang@google.com>, Krzysztof Kozlowski <krzk@kernel.org>, 
	Subhash Jadavani <sjadavani@google.com>, Peter Griffin <peter.griffin@linaro.org>, 
	=?UTF-8?Q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
	Brian Norris <briannorris@chromium.org>, Conor Dooley <conor+dt@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Rob Herring <robh@kernel.org>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
	linux-samsung-soc@vger.kernel.org, Juan Yescas <jyescas@google.com>
Content-Type: text/plain; charset="UTF-8"

Hi,

On Tue, Dec 8, 2026 at 8:05 AM Tudor Ambarus <tudor.ambarus@linaro.org> wrote:
>
> > +  The "host" of an MBA instance has full access to everything in the MBA
> > +  instance. It can access its own private set of "host" MBA registers, the
> > +  "global" MBA registers, and all of the "client" MBA registers.
>
> would it worth to specify that the global registers are read only?

Yes, clarifying that makes sense. In hardware, almost all of the global
registers are read-only identification and configuration registers
(version, mailbox count, per-mailbox buffer sizes, etc.); there is a
clock-gating override register in the global space as well, though
clients only ever read from this region. I'll clarify in the description
that the global registers are read-only from the client's perspective
and expose hardware configuration.


> > +properties:
> > +  compatible:
> > +    const: google,lga-mailbox-array
> > +
> > +  reg:
> > +    items:
> > +      - description: Host registers (not accessible to client)
>
> why an AP-inaccessible host region is described?

Originally this was forward-looking: in newer SoCs the global register
space goes away completely, leaving only the host and client spaces, and
I thought keeping the host region in `reg` was needed so the MBA node
would still have a unit address.

Reconsidering it after your question, dropping the host region makes
more sense:
1. Even on Laguna, the GSA MBA instance puts the host behind a dedicated
   isolated APB port, so its host registers aren't even mapped into the
   AP's address space (the AP only sees global at 0x0e000000 and clients
   starting at 0x0e010000).
2. For future SoCs without a global region, omitting `reg` on the parent
   and keeping a non-empty `ranges` still gives the MBA node a valid
   unit address from the parent-bus address in `ranges` (matching
   existing bindings like `samsung,exynos-dwc3.yaml`).

Since these bindings explicitly describe the MBA from a single client's
point of view, I'll drop the host region from `reg` in v4 so `reg` only
describes the global registers.


> > +      - description: Global registers
>
> if both items stay, maybe add reg-names too?

With the host region dropped, `reg` only has a single entry
(`maxItems: 1`) for the global registers, so `reg-names` won't be
needed.


> > +  ranges: true
>
> ranges: true allows any number of entries. A maxItems: 1 would document the
> single client region

Sounds good, I'll change `ranges` to `maxItems: 1` in v4.


> > +      reg:
> > +        maxItems: 1
> > +        description:
> > +          Offset and size of this mailbox's client register window within
> > +          the region mapped by `ranges`. Must be a 0x1000-byte aligned
>
> can we make the dt schema check this constraint?

Yes, `dtschema` accepts `multipleOf: 0x1000` on the first cell of the
child `reg` entry, and we can also tighten the child `patternProperties`
regex to `^mailbox@(0|[1-9a-f][0-9a-f]*000)$`. I tested both with
`dt-doc-validate` and `dt-validate` and they catch unaligned offsets
cleanly. I'll add that in v4.


> > +      google,rx-payload-words:
> > +        $ref: /schemas/types.yaml#/definitions/uint32
> > +        maximum: 256
> > +        default: 0
> > +        description:
> > +          The number of 32-bit words in each mailbox message from the remote
> > +          processor. May be 0 for doorbell-only. If not specified this is
> > +          assumed to be 0.
>
> ("If not specified this is assumed to be 0"); default: 0 already says that

I'll drop the redundant sentence.


> > +      google,mba-queue-mode:
>
> so google,tx-payload-word implies google,mba-queue-mode but
> google,rx-payload-word doesn't.
>
> Would it be cleared to encode the convention directly, e.g.
> google,tx-queue-payload-words,
> google,rx-queue-payload-words,
> google,rx-payload-words
>
> Or maybe have a single convention property, e.g.
> google,mailbox-mode = "rx", "tx", "half-duplex", "rx-queue", "tx-queue",
> and google,payload-words.

Agreed that the asymmetry in v3 (where `google,tx-payload-words` implies
queue mode while `google,rx-payload-words` does not) is a bit awkward.

Between your two suggestions, the first option
(`google,tx-queue-payload-words`, `google,rx-queue-payload-words`, and
`google,rx-payload-words`, dropping `google,mba-queue-mode` and making
the three mutually exclusive) looks cleaner to me:
- Each queued mailbox only needs a single self-describing property
  instead of pairing a payload size with a separate boolean.
- With `google,mailbox-mode` + `google,payload-words`, `"half-duplex"`
  is somewhat ambiguous because non-queue TX payloads can vary in size
  per transfer (specified by the client driver at send time), whereas
  only RX needs a fixed word count in DT so the ISR knows how many words
  to read. Also, `google,payload-words` wouldn't apply to `"tx"`, and
  bidirectional doorbell-only mailboxes (which don't use shared memory
  at all) don't fit cleanly into `"half-duplex"` without adding more
  mode strings.

Does going with `google,tx-queue-payload-words`,
`google,rx-queue-payload-words`, and `google,rx-payload-words` sound
good to you?


> > +        mailbox-array@5240000 {
>
> mailbox-array isn't a generic node name. Shall we use mailbox?

I guess? I don't feel super strongly about it, but to me it feels
weird to call this a "mailbox" since it isn't a mailbox itself.
It's just the overall container of a bunch of mailboxes.

Do any DT maintainer folks have any opinion here? I guess if I
don't hear anything I'll change this to mailbox@ as suggested.


> > +            reg = <0x0 0x05240000 0x0 0x00010000>,
> > +                  <0x0 0x05250000 0x0 0x00010000>;
> > +            ranges = <0x0 0x0 0x05260000 0x00020000>;
>
> if host, global and client regions are always contiguous within
> an instance, we could have a single reg covering the whole block.
> Is the layout fixed?

Two reasons to keep the parent `reg` separate from the client `ranges`:
1. As noted above, the host region is not always mapped into the AP's
   address space (for GSA on Laguna, the AP only sees global and
   client).
2. On Laguna the global (64 KiB) and client (4 KiB per mailbox) regions
   are contiguous, but individual 4 KiB client slots are
   firewall-protected and may belong to other processors or security
   realms (such as TF-A, GDMC, or AOC). Keeping the client space in
   `ranges` and giving each AP-accessible sub-node its own `reg` means
   Linux only describes and maps the slots it actually owns, and avoids
   overlapping parent and child `reg` windows (which would conflict with
   `devm_of_iomap()` claiming each child's resource).

With the host region dropped, the parent's `reg` will just cover the
global registers (`0x10000` bytes) and `ranges` will map the client
region.


> > +            mailbox@5000 {
> > +                reg = <0x5000 0x1000>;
> > +                interrupts = <GIC_SPI 255 IRQ_TYPE_LEVEL_HIGH 0>;
> > +
> > +                #mbox-cells = <0>;
>
> direction isn't described for non-queue mailboxes. This could be
> doorbell-only, variable size TX or half duplex.
> google,mailbox-mode and google,payload-words would work here too.

That's intentional for non-queue mailboxes. Unlike queue mode (where TX
vs RX changes how the controller sets up virtual channels, queue
tracking, and IRQ masks), in non-queue mode the hardware is symmetric
and the controller driver doesn't need to distinguish between
doorbell-only, variable-size TX, and half-duplex with 0-word RX. The
client driver passes the TX payload size on each transfer, so the only
thing the controller needs from DT is how many words to read on an RX
interrupt (0 by default).

I can add brief comments in the example above `mailbox@4000` and
`mailbox@5000` to make it clearer what conventions they illustrate.

Thanks for the review!

-Doug
