Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=136.175.108.89
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798897429;
	b=4bgMOeVx6zlKEX8vBhrFMvR9VQw6r3z2n7F64ItNfq7Az0qgzg4YrrpsOD8cWAzyscha
	 piT301ENKDPZYjsiOqtqfJfUXdUXnYt+Cz5oN6eha5aKcl2FpOjh1bENypjRi/4AajFfX
	 x/6LOHvvJZYulVoB+8FS0bltTgrGOM8DVHO8l0v1vw+Gh/oIcy4+C7wmfOZ2VCOzBTYag
	 0jUR9BMLCaWXjeCgCL2DFFzieVFYe0vfGqqaJ6ofPZkTOhqjxlsLh2MOUAeplR9BvkmzA
	 5/wE7j32Iq1oPYbKzFtv0m7msr0P6Mvg8LQ9uUUuGxn/9I7p3c38T79f4fmnAfDhx3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798897429;
	h=DMARC-Filter:Received:X-Zone-Loop:X-Originating-IP:Received:
	 DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-Authenticated-Id;
	bh=4SqrWaIHOZVL4sG6xHOomlXfuhAEqBI3vVYFUfVDz9o=;
	b=Qar5Jp0d4o+dG+gwf2TxQtDbkkicWI4Sk+9rTCxH8CJD1qgDyJ3kKnlHa52c2d/ywmQO
	 sP6s2JdJxPkXwCwjZCJak3H0jFntlCmteqmRc7O3RRyxvXKGzXM8JGKeHuLb/d/qyfCwD
	 qdPpSgLhJ24Vzd7AhnYhpr99tqR2q+oP6Z3QrbcpyKJ6+eOgxEjLnqXtlLc6M7xuPH+ac
	 dBLT/xHaEQEgTExtPDy19goL1lCD0vox5NDVUqao27utL9BjY8W0Pk1LuJtUIkvhqH+B/
	 MIdMFSqGEzBnJ6wkq3fJFVBRZwtEgS9fHFhunvCwOKHaE5PLjdk6N/KxOAE7jJwZszQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bydra.dev;
	spf=pass smtp.mailfrom=bydra.dev;
	dkim=pass header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=geVJ2qrY;
	arc=none smtp.remote-ip=136.175.108.89
Received: from mail-108-mta89.mxroute.com (mail-108-mta89.mxroute.com [136.175.108.89])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A172606A683
	for <devicetree@vger.kernel.org>; Sat,  2 Jan 2027 13:43:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A172606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bydra.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bydra.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bydra.dev header.i=@bydra.dev header.a=rsa-sha256 header.s=x header.b=geVJ2qrY
Received: from filter006.mxroute.com ([136.175.111.3] filter006.mxroute.com)
 (Authenticated sender: mN4UYu2MZsgR)
 by mail-108-mta89.mxroute.com (ZoneMTA) with ESMTPSA id 1a2d6a4452a000b42b.009
 for <devicetree@vger.kernel.org>
 (version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384);
 Sat, 02 Jan 2027 13:43:39 +0000
X-Zone-Loop: 7dd87e3d230a23a6a581fbb2f78690dd475426cbaeee
Received: by filter007.mxroute.com (Postfix) id 4k1hj625WRzWZgh;
	Sat, 02 Jan 2027 13:43:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=bydra.dev;
	s=x; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:Date:
	Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID; bh=4SqrWaIHOZVL4sG6xHOomlXfuhAEqBI3vVYFUfVDz9o=; b=geVJ2q
	rYxMewROBUTdKfAsUbrl+c/B7h+9XXLt5GPgncQktguW3OVMrTu3VQM6m0Qf7u0onnACO+jXOpHuH
	76yEmiD/cAYROc8zwKLGtIDS3CPcFbiiVUSYmvsD9CFYU9W7r2IxAEnCdMMoF+pMYAAFd4YTwe96v
	9WdjI3UJtHM9vX7EnE/OB3PXtHlEr4IEuUDTFFSRW4iYnpoh1YoOw5Eg9lRchrwrmNtmrKcfQp3s8
	Szr5CCIAT2VOO5yqnsrJZQ16BNai6uDHQyRjD1bkLRX/yDSP1ftXOfJk6Wzd4Pjteh2XoOU8Nr7Pv
	YjypJPL3PfId/j0HLchlBtcx6DoQ==;
Received: from submission.mxroute.com
	by sunfire.mxrouting.net with esmtpsa  (TLS1.3) tls TLS_AES_256_GCM_SHA384
	(Exim 4.100.2)
	(envelope-from <oss@bydra.dev>)
	id 1xjzOS-00000001lDu-2SvH;
	Sat, 02 Jan 2027 14:43:37 +0100
From: Dra <oss@bydra.dev>
To: Rob Herring <robh@kernel.org>,
	Saravana Kannan <saravanak@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>,
	Oreoluwa Babatunde <oreoluwa.babatunde@oss.qualcomm.com>,
	Wandun Chen <chenwandun1@gmail.com>,
	Radhey Shyam Pandey <radhey.shyam.pandey@amd.com>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	linuxppc-dev@lists.ozlabs.org,
	devicetree@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] of: reserved_mem: Reserve /memreserve/ entries before allocating memory
Date: Sun,  3 Jan 2027 00:43:26 +1100
Message-ID: <20270102134327.12614-1-oss@bydra.dev>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20270102032634.92576-1-oss@bydra.dev>
References: <20270102032634.92576-1-oss@bydra.dev>
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Authenticated-Id: oss@bydra.dev

Hi,

I found a setup that hits the reserved_mem array case of this patch
(aa05faf81583) without a made-up device tree: kdump on powerpc. For
Madhavan and linuxppc-dev, whom I am adding, the patch is here:
https://lore.kernel.org/all/20270102032634.92576-1-oss@bydra.dev/

With kexec_file_load(), a ppc64 kdump kernel gets all memory from 0 to
the end of the crash kernel area as usable memory
(get_usable_memory_ranges()). Only a /memreserve/ entry keeps it away
from the crashed kernel's memory below that area, and the entry starts
at 64 KiB (setup_new_fdt_ppc64()). With 64 KiB pages, the default on
Book3S 64, memblock skips the first page, so the reserved_mem array
goes to 0x10000, the start of that memory. With 4 KiB pages it goes to
0x8000, inside the first 64 KiB, which are backed up.

QEMU powernv9 with its own skiboot, which creates seven reserved-memory
regions, mainline f69035c81d74, crashkernel=256M, kdump kernel with
memblock=debug (lines shortened):

  memblock_alloc_try_nid_raw: 280 bytes ... fdt_scan_reserved_mem
  __memblock_reserve: [0x0000000000010000-0x0000000000010117] ...
  ...
  __memblock_reserve: [0x0000000000010000-0x0000000007ffffff] ...

The first reservation is the array. The second is the /memreserve/
entry, made afterwards by early_init_fdt_scan_reserved_mem().

239 bytes of the crashed kernel's text, from do_IRQ+0xb0 on, had
changed by the end of the boot. They would be wrong in the vmcore.

With the patch, the array goes to 0x88f0000, inside the crash kernel
area, and those bytes stay as they were.

v7.4 should not be affected, because its array is static during the
scan. kexec-tools sets up the same layout for kexec_load(). I only read
both, and ran nothing on real hardware. As with the patch, I used an AI
coding assistant (Claude Code).

One side effect that I missed: MIPS reserves its kernel image only
after the scan, so memblock still sees it as free. On Malta the three
/memreserve/ entries cover all memory below the kernel. With a
/reserved-memory node added, the patch therefore moves the array from
0x1000, inside an entry, to _text, and a dynamically placed region of
64 KiB from 0x1040 to _text + 0x40. The first 1 KiB of the image is
unused, which is enough for an array of 51 regions on a 32-bit kernel.
With 60 regions the array overwrites kernel code, and the dynamic
region lies on kernel code in any case. malta.dts has no
/reserved-memory node, and I know of no affected board. Reserving the
image before the scan avoids all of this. That belongs in the MIPS
code, and I sent a patch for it:
https://lore.kernel.org/all/20270102134009.49893-1-oss@bydra.dev/

If you want this in the changelog, I can send a v2.

Thanks,
Dra
