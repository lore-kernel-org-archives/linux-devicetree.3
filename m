Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796763785;
	b=yvREyw3/53Gjc+d4PD922A7II1lipsYBG/7FFO08avCEiy0Wxtt1W5sJq1Ju1GfWruwv
	 x06kQK7ac++juZWD5yPuPgdjP7BtAgRtHI1/6FEodjmKKIelpySW/af7KI99jpGnvgVe1
	 +HmCyEXKGKIbFGts7tFVF6Tk0dZtBG7F9Dr3dZAhDpQYTRN/00OuejhcUi7rnm+mlP1k1
	 wY2dhHt9s6xMXNfs7vkJYqrvS/FGbVomYkttKTzxUeLHsI/pkz29Fj79GDuRTuLSxz/cp
	 jUgF1GmVF2jadXPqIiLXe2OKBaWETuweImkGqibnEIdxP6ONfWwYRQasoDFp9WRYEuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796763785;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=iHcphjmQ0hhshVgotVLahGXe/6YwTRmZHa7oU9+mIy0=;
	b=A7lkX2TCf3DJDpp4yksxA4TW5nwIf0iTYORwjDU8b45RMasKZ9n3orf/s/KiHUrd91u7
	 UZn89DNHqBXAYAA3D+FMHEAyXS7E2VPsrDEgLWvq8fN2IMafEH/4zpNvgUoS4cWUxVjfD
	 I4pkCOrvkbC+MMpMMJkpGMNNidl7XkpGFmFBa7tjYm8CcAYTl+THFegOmoZxDMn2zqh5v
	 PhzHNTdPXMcZXTH8oWabPvu9BRUThq07/Gn7XfhQmfZatqx/uuxgSxoEgegxtr+3axhek
	 VmHny+W0f+y51AV9jgPKlg6El0k0sVe7b6PKm82/XIy3KQbg8FojVUKtyFN+CAbC5yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="H/Yj4Vuq";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B289606A32D
	for <devicetree@vger.kernel.org>; Tue,  8 Dec 2026 21:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H/Yj4Vuq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 89ED91F00A06;
	Tue,  8 Dec 2026 21:03:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796763784;
	bh=iHcphjmQ0hhshVgotVLahGXe/6YwTRmZHa7oU9+mIy0=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H/Yj4Vuqvyva+VykDy+lwiZq1iDMBtZfkMS63fZd1DXxfi4wOkDtsVu5Ug3v41AW0
	 IV2nu4V/iH50taA4r4D2O4dJffao1pDAhpQGivhk6xyrvVl+T/GqjE7ejmWAxdyYFm
	 /LJzeSyUUW74O8tXB5AVgL1JpDLJ5GHGBw4C1AqDVRKqfiP0X8zZFJAbse03M5acv2
	 CV8G2/8IawJcbcFkmJ4+ngafJEFb3NF3ZHLrZbjFTMaKGXAHC8efjldIGIS5epba19
	 tuICZxLPda7ohrRNLNRv1yqSNPYEY0kk86Sw4kA0wOxzQM6Tc2fbyHOlaTiEWcmcZy
	 OUWihJ8Ir7D7g==
Message-ID: <sashiko-outbox-257468@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 13/27] media: mali-vpu: add firmware message
 transport
Reply-To: sashiko-reviews@lists.linux.dev
To: "Charvi Mehta" <charvi.mehta@arm.com>, devicetree@vger.kernel.org
Cc: robh@kernel.org, conor+dt@kernel.org, media-ci@linuxtv.org
In-Reply-To: <20261208175752.2626037-14-charvi.mehta@arm.com>
References: <20261208175752.2626037-1-charvi.mehta@arm.com>
 <20261208175752.2626037-14-charvi.mehta@arm.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 21:03:04 +0000

Thank you for your contribution! Sashiko AI review found 6 potential
issues to consider:
- [High] media: mali-vpu: mali_vpu_fw_write_msg() syncs in_wpos before
  in_data
- [Medium] media: mali-vpu: mali_vpu_fw_read_msg() invalidates out_data
  before out_wpos
- [Medium] media: mali-vpu: unaligned u32 pointer access on struct
  mve_msg_header
- [Low] media: mali-vpu: missing linux/types.h include in
  mali-vpu-protocol-def-v3.h
- [Low] media: mali-vpu: mali_vpu_fw_parse_msg() checks only last byte
  for error NUL
- [Low] media: mali-vpu: over-broad 4 KB DMA sync on every firmware
  message
--

commit b2326d88f97e49617ae6abebebe1939dc11c95be
Author: Charvi Mehta <charvi.mehta@arm.com>

media: mali-vpu: add firmware message transport

This commit adds helpers to write request messages to and read/parse respon=
se
messages from the shared circular firmware queues, along with the v3 protoc=
ol
queue and message definitions.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c b/dr=
ivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> index 23fb4eb24d8f7..d74d2674e72be 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-firmware.c

[ ... ]

> @@ -388,3 +389,382 @@ void mali_vpu_fw_cleanup(struct mali_vpu_fw *fw)
>  	mali_vpu_fw_unmap_core_regions(fw);
>  	memset(fw, 0, sizeof(*fw));
>  }
> +
> +/*
> + * Read arbitrary byte count from circular u32 queue payload area.
> + * Return new read position in the queue.
> + */
> +static u16 mali_vpu_fw_read32n(u32 *src, u16 offset, u32 *dst, size_t si=
ze)
> +{
> +	u32 v;
> +
> +	for (; size >=3D sizeof(u32); size -=3D sizeof(u32)) {
> +		*dst++ =3D READ_ONCE(src[offset]);
> +		offset =3D (offset + 1) % MVE_COMM_QUEUE_SIZE_IN_WORDS;
> +	}

[ ... ]

> +static int mali_vpu_fw_read_msg(struct mali_vpu_fw *fw,
> +				struct mali_vpu_fw_proto_page *host_page,
> +				struct mali_vpu_fw_proto_page *mve_page,
> +				u16 *code, void *payload, size_t *size)
> +{
> +	struct mve_comm_area_host *host =3D host_page->cpu;
> +	struct mve_comm_area_mve *mve =3D mve_page->cpu;
> +	struct mve_msg_header hdr;
> +	u16 rpos, out_wpos;
> +	ssize_t capacity;
> +
> +	if (!host || !mve)
> +		return -EINVAL;
> +
> +	dma_sync_single_for_cpu(fw->dev, mve_page->dma, MALI_VPU_PAGE_SIZE,
> +				DMA_FROM_DEVICE);
> +
> +	rpos =3D READ_ONCE(host->out_rpos);
> +	out_wpos =3D READ_ONCE(mve->out_wpos);

[Severity: Medium]
Can this read stale message data on non-coherent DMA platforms?

mve_page is allocated as a cached streaming DMA page in
mali_vpu_fw_map_region(), and the full-page invalidation happens before
observing mve->out_wpos:

CPU                               VPU firmware
dma_sync_single_for_cpu(mve_page)
  (speculative prefetch caches
   old mve->out_data)
                                  write mve->out_data
                                  write mve->out_wpos
READ_ONCE(mve->out_wpos)
dma_rmb()
mali_vpu_fw_read32n()  <-- reads stale cached out_data

dma_rmb() orders CPU loads but does not invalidate speculatively prefetched
cache lines, so mali_vpu_fw_read32n() can read old header or payload words
and return -EPROTO or corrupted responses.  mali_vpu_fw_print_debug() does
the same upfront invalidation.

Allocating the shared ring pages with dma_alloc_coherent(), or syncing
mve->out_wpos first and invalidating mve->out_data only after out_wpos
advances, would avoid this.

[ ... ]

> +	/* Firmware publishes out_wpos after writing the message. */
> +	dma_rmb();
> +
> +	rpos =3D mali_vpu_fw_read32n(mve->out_data, rpos, (u32 *)&hdr, sizeof(h=
dr));

[Severity: Medium]
Can this perform an unaligned u32 access on hdr?

struct mve_msg_header contains only two u16 fields, so it has 2-byte natural
alignment rather than 4-byte alignment.  Casting &hdr (and generic void *
payload pointers) to u32 * and dereferencing *dst++ in mali_vpu_fw_read32n()
can trigger CONFIG_UBSAN_ALIGNMENT warnings or alignment faults on
strict-alignment architectures when the compiler places hdr at a 2-byte
offset on the stack.  mali_vpu_fw_write32n(), mali_vpu_fw_write_msg(), and
mali_vpu_fw_print_debug() have the same cast.

Taking void * / const void * and using put_unaligned() / get_unaligned() (or
memcpy() via a local u32) avoids the misaligned dereference.

[ ... ]

> +	wpos =3D mali_vpu_fw_write32n(host->in_data, wpos, (const u32 *)&hdr, s=
izeof(hdr));
> +	wpos =3D mali_vpu_fw_write32n(host->in_data, wpos, (const u32 *)payload=
, size);
> +
> +	/*
> +	 * Publish the producer position only after the complete message has
> +	 * been written.
> +	 */
> +	dma_wmb();
> +	WRITE_ONCE(host->in_wpos, wpos);
> +
> +	dma_sync_single_for_device(fw->dev, host_page->dma, sizeof(*host), DMA_=
TO_DEVICE);

[Severity: High]
Can the VPU observe the updated host->in_wpos before host->in_data reaches
DRAM on non-coherent DMA platforms or with SWIOTLB?

host_page is a cached streaming DMA page from mali_vpu_fw_map_region(), and
in struct mve_comm_area_host, in_wpos sits at offset 2 (cache line 0) ahead
of in_data (offsets 16..4095).  Because dma_wmb() does not flush caches and
arch_sync_dma_for_device() on arm64 (and SWIOTLB bounce copying) sweeps
upward from offset 0, host->in_wpos is published to device-visible memory
before the rest of host->in_data is cleaned.  A polling firmware core can
then read stale or zeroed message words, causing protocol corruption or
session errors.

Using dma_alloc_coherent() for the shared ring pages, or syncing
host->in_data before dma_wmb() and WRITE_ONCE(host->in_wpos, wpos) followed
by a separate sync of host->in_wpos, would keep the ordering intact.

[Severity: Low]
Is a full 4 KB DMA sync needed on every message read and write?

mali_vpu_fw_write_msg() cleans all sizeof(*host) bytes even for small
requests, and mali_vpu_fw_read_msg() invalidates the entire MALI_VPU_PAGE_S=
IZE
mve_page before checking whether mve->out_wpos has changed, even though
host->out_rpos and mve->in_rpos already use targeted 2-byte syncs.  On
non-coherent platforms this wastes cache-maintenance work and evicts
unmodified ring lines on every message and empty queue poll.

Syncing only out_wpos first and then the active ring slice (or using
dma_alloc_coherent() for the protocol pages) would avoid flushing unmodified
parts of the page.

[ ... ]

> +	case MVE_RESPONSE_CODE_ERROR: {
> +		size_t message_offset =3D offsetof(struct mve_response_error, message);
> +		size_t message_size;
> +
> +		if (size < message_offset + 1 || size > sizeof(fw_msg.error))
> +			return -EPROTO;
> +
> +		message_size =3D size - message_offset;
> +		if (fw_msg.error.message[message_size - 1] !=3D '\0')
> +			return -EPROTO;

[Severity: Low]
Could checking only the last byte reject a valid NUL-terminated error
message?

struct mve_response_error is a fixed 132-byte structure, so if firmware sen=
ds
a NUL-terminated string followed by non-zero trailing struct or word paddin=
g,
this check rejects the message with -EPROTO after host->out_rpos has already
advanced, discarding the firmware error code and message text.

Checking !memchr(fw_msg.error.message, '\0', message_size) validates NUL
termination within the received payload without rejecting trailing padding,
and strscpy() already stops at the first NUL byte.

> diff --git a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3=
.h b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
> index b6d46f91287c4..834563d83c224 100644
> --- a/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
> +++ b/drivers/media/platform/arm/mali-vpu/mali-vpu-protocol-def-v3.h
> @@ -122,6 +122,150 @@
>  /* One struct mve_rpc_communication_area located here */
>  #define MVE_COMM_RPC_ADDR	(0x1007F000u)
> =20
> +/*
> + * One page of memory (4 kB) is used for each queue,
> + * so maximum 1024 words, but need room for some counters as well,
> + * see structs mve_comm_area_mve and mve_comm_area_host below.
> + */
> +#define MVE_COMM_QUEUE_SIZE_IN_WORDS 1020
> +
> +/* This is the part of the message area that is written by host. */
> +struct mve_comm_area_host {
> +	u16 out_rpos;
> +	u16 in_wpos;
> +	u32 reserved[3];

[Severity: Low]
Should mali-vpu-protocol-def-v3.h include linux/types.h now that it uses u16
and u32?  Without it, including this header standalone or before a header
that pulls in linux/types.h will fail to compile.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208175752.2626=
037-1-charvi.mehta@arm.com?part=3D13
