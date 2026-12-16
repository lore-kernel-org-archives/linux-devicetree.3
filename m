Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=170.10.129.124
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797410687;
	b=sFfRTbUla63oKx7MsRj6x/HDh+W7sQZ4hlRZwa/tWIDv64ws90U4ifpsjzRL8LRYzehV
	 aEnSU2fcHe4f++UbfynOsp7xFjm9MRQVzi2+gj+zs/k6WJAPIAo4TmUYz6BxE7DwUjHQD
	 r8Lm1SZcss4f3SwvkwjbytU0pt/+6wdtgyOCv9H+b+MljZ9SUKEkIo0FuOVamwmIV5TyB
	 kUGmLfnCoMxi63IXWDi4Go0UhQ7lc0gq9L7Gs3GRcjkym4QUaw1oD0ZC/VfBJkqpo566y
	 PmPrc3GsbJtF8gJi6J1EijyX//PZftR+rXApgO+qEh2+kOQR98qBzIn0O08beMUu6QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797410687;
	h=DMARC-Filter:DKIM-Signature:Received:X-MC-Unique:
	 X-Mimecast-MFC-AGG-ID:Received:Received:From:Date:Subject:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:Message-Id:
	 References:In-Reply-To:To:Cc:X-Developer-Signature:X-Developer-Key:
	 X-Scanned-By;
	bh=LI27MH8vx1q0yAal5EWRWHTXaIbBPxjgbudJovodk7A=;
	b=rlQqYKEuGL6B3kBa0rO3qR0P5ANbw6e88npcN3/uPvmOa5DI6+pCgbnD3xAnQCqhACIn
	 RVfwWy1QmXXc3emKMuQq12GFsPR71A/nbRpvp4qxD02WcTC+eVbu9Rh3WrZAbdI1pklIr
	 fX6a1sHczf6tohRaTGx4nGTuTBCq8ILExgaAcpuzY+rt2IbPidQkzShbDLB2BckHk8rHS
	 1m1NFi6y7tcqQN3rmwxgG7dEwgREma9KUgpas1cC304uckuUl1RabDgHNuDNcYSNHOqFw
	 jsQm1l5yJXupSnjZ9DJR1Rj8ETl/0ovobv+E9wy5YZucS6brOkk823TV4xqYXjbBhwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=redhat.com;
	spf=pass smtp.mailfrom=redhat.com;
	dkim=pass header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T1hJdsaU;
	arc=none smtp.remote-ip=170.10.129.124
Received: from us-smtp-delivery-124.mimecast.com (us-smtp-delivery-124.mimecast.com [170.10.129.124])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D8E606A320
	for <devicetree@vger.kernel.org>; Wed, 16 Dec 2026 08:44:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2D8E606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=redhat.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=redhat.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=T1hJdsaU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
	s=mimecast20190719; t=1797410685;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=LI27MH8vx1q0yAal5EWRWHTXaIbBPxjgbudJovodk7A=;
	b=T1hJdsaUrQO0jbj+4+6ChMiAN0zL0fDGFof+ZA13k6XUhOfh6lUcRjv103no6Z3b+UhNtx
	3h0MqiV2HnGY+XVv09nMwgr7tKKukWlYr83aPPRllwtGDw4HhQcrhUh6k/mWnLyLai4bAB
	AHyiPlKu+jrzJpBX3HEq9OCdowcm1yc=
Received: from mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com
 (ec2-54-186-198-63.us-west-2.compute.amazonaws.com [54.186.198.63]) by
 relay.mimecast.com with ESMTP with STARTTLS (version=TLSv1.3,
 cipher=TLS_AES_256_GCM_SHA384) id us-mta-279-N4BAH9fdPrK9G7dA9Lgzcw-1; Wed,
 16 Dec 2026 08:44:41 +0000
X-MC-Unique: N4BAH9fdPrK9G7dA9Lgzcw-1
X-Mimecast-MFC-AGG-ID: N4BAH9fdPrK9G7dA9Lgzcw_1797410678
Received: from mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com [10.30.177.93])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
	(No client certificate requested)
	by mx-prod-mc-03.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 427C119560AD;
	Wed, 16 Dec 2026 08:44:38 +0000 (UTC)
Received: from aesteve-thinkpadp1gen8.rmtes.csb (headnet03.pony-001.prod.rdu2.dc.redhat.com [10.4.224.30])
	by mx-prod-int-06.mail-002.prod.us-west-2.aws.redhat.com (Postfix) with ESMTPS id 284EA18004F9;
	Wed, 16 Dec 2026 08:44:31 +0000 (UTC)
From: Albert Esteve <aesteve@redhat.com>
Date: Wed, 16 Dec 2026 09:44:19 +0100
Subject: [PATCH 1/7] rust: of: add Node type
X-Mailing-List: devicetree@vger.kernel.org
List-Id: <devicetree.vger.kernel.org>
List-Post: <mailto:devicetree@vger.kernel.org>
List-Help: <mailto:devicetree+help@vger.kernel.org>
List-Subscribe: <mailto:devicetree+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:devicetree+unsubscribe@vger.kernel.org>
List-Owner: <mailto:devicetree+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261216-drm_bridge_bindings-v1-1-6d6239c260c0@redhat.com>
References: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
In-Reply-To: <20261216-drm_bridge_bindings-v1-0-6d6239c260c0@redhat.com>
To: Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, 
 Gary Guo <gary@garyguo.net>, 
 =?utf-8?q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
 Alice Ryhl <aliceryhl@google.com>, Trevor Gross <tmgross@umich.edu>, 
 Danilo Krummrich <dakr@kernel.org>, 
 Daniel Almeida <daniel.almeida@collabora.com>, 
 Tamir Duberstein <tamird@kernel.org>, 
 Alexandre Courbot <acourbot@nvidia.com>, 
 =?utf-8?q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
 Rob Herring <robh@kernel.org>, Saravana Kannan <saravanak@kernel.org>, 
 David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, 
 Igor Korotin <igor.korotin@linux.dev>
Cc: rust-for-linux@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org, 
 Albert Esteve <aesteve@redhat.com>, mripard@kernel.org, 
 luca.ceresoli@bootlin.com
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797410662; l=4346;
 i=aesteve@redhat.com; s=20260827; h=from:subject:message-id;
 bh=VoO7aYV8UQ7K9LZOgbXaFV+sL91XeZ2Q8ptELr+89vY=;
 b=rr3iwp2S+C7ucwXPU/98GiEvlska8/3b8y6Bl3kjDctmUkWqvBx1e2P2nY8mn93rmAc7sT83a
 AnaO64QaVm+BRHm6p/XE4P7Gcx5tegFcyN5JDSdPpulFIjWeFTmUXmy
X-Developer-Key: i=aesteve@redhat.com; a=ed25519;
 pk=zI2RBeZgocwYm3AkJW4CtjoJnKoDZrfBl1xe5Ed6h+U=
X-Scanned-By: MIMEDefang 3.4.1 on 10.30.177.93

Add a Rust abstraction for `struct device_node`, the device
tree node type.

`Node` wraps `struct device_node` type pointer and implements
`AlwaysRefCounted`, allowing owned references to device
tree nodes to be held. To do so, add C helpers to make
them always accessible from Rust bindings, independently
from the configuration.

This abstraction is needed for subsequent patches, in particular
for creating drm_bridge instances from a device's node.

Signed-off-by: Albert Esteve <aesteve@redhat.com>
---
 rust/helpers/device.c |  5 +++++
 rust/helpers/of.c     | 10 +++++++++
 rust/kernel/of.rs     | 60 +++++++++++++++++++++++++++++++++++++++++++++++++++
 3 files changed, 75 insertions(+)

diff --git a/rust/helpers/device.c b/rust/helpers/device.c
index 3be4ee590784..d6087ac862c6 100644
--- a/rust/helpers/device.c
+++ b/rust/helpers/device.c
@@ -30,3 +30,8 @@ __rust_helper const char *rust_helper_dev_name(const struct device *dev)
 {
 	return dev_name(dev);
 }
+
+__rust_helper struct device_node *rust_helper_device_of_node(const struct device *dev)
+{
+	return dev->of_node;
+}
diff --git a/rust/helpers/of.c b/rust/helpers/of.c
index 8f62ca69e8ba..dca306852975 100644
--- a/rust/helpers/of.c
+++ b/rust/helpers/of.c
@@ -6,3 +6,13 @@ __rust_helper bool rust_helper_is_of_node(const struct fwnode_handle *fwnode)
 {
 	return is_of_node(fwnode);
 }
+
+__rust_helper struct device_node *rust_helper_of_node_get(struct device_node *node)
+{
+	return of_node_get(node);
+}
+
+__rust_helper void rust_helper_of_node_put(struct device_node *node)
+{
+	of_node_put(node);
+}
diff --git a/rust/kernel/of.rs b/rust/kernel/of.rs
index d0318f62afd7..5a146100ae02 100644
--- a/rust/kernel/of.rs
+++ b/rust/kernel/of.rs
@@ -4,9 +4,13 @@
 
 use crate::{
     bindings,
+    device::Device,
     device_id::{RawDeviceId, RawDeviceIdIndex},
     prelude::*,
+    sync::aref::AlwaysRefCounted,
+    types::Opaque,
 };
+use core::ptr::NonNull;
 
 /// IdTable type for OF drivers.
 pub type IdTable<T> = &'static dyn kernel::device_id::IdTable<DeviceId, T>;
@@ -53,3 +57,59 @@ macro_rules! of_device_table {
         $crate::module_device_table!("of", $crate::of::DeviceId, $($tt)*);
     };
 }
+
+/// A device tree node (`struct device_node`).
+///
+/// # Invariants
+///
+/// The inner pointer is always a valid, non-null pointer to a `struct device_node`
+/// with a positive reference count.
+#[repr(transparent)]
+pub struct Node(Opaque<bindings::device_node>);
+
+impl Node {
+    /// Creates a reference from a raw pointer.
+    ///
+    /// # Safety
+    ///
+    /// `ptr` must be a valid, non-null `struct device_node` pointer that remains
+    /// valid for the lifetime `'a`.
+    pub unsafe fn from_raw<'a>(ptr: *const bindings::device_node) -> &'a Self {
+        // SAFETY: Caller guarantees `ptr` is valid and lives for `'a`.
+        unsafe { &*ptr.cast() }
+    }
+
+    /// Returns the raw pointer to the underlying `struct device_node`.
+    pub(crate) fn as_raw(&self) -> *const bindings::device_node {
+        self.0.get() as _
+    }
+
+    /// Returns the device tree node of `dev`, if it has one.
+    ///
+    /// The returned reference is borrowed from `dev`: the device keeps its
+    /// node for as long as it exists.
+    pub fn from_device<'a>(dev: &'a Device) -> Option<&'a Self> {
+        // SAFETY: By the type invariants, `dev.as_raw()` is a valid pointer to a
+        // `struct device`.
+        let ptr = unsafe { bindings::device_of_node(dev.as_raw()) };
+        if ptr.is_null() {
+            return None;
+        }
+        // SAFETY: `ptr` is non-null, as checked above, and lives for as long as
+        // `dev`.
+        Some(unsafe { Self::from_raw(ptr) })
+    }
+}
+
+// SAFETY: By the type invariants, this type is always refcounted.
+unsafe impl AlwaysRefCounted for Node {
+    fn inc_ref(&self) {
+        // SAFETY: The type invariant guarantees the pointer is valid.
+        unsafe { bindings::of_node_get(self.as_raw().cast_mut()) };
+    }
+
+    unsafe fn dec_ref(obj: NonNull<Self>) {
+        // SAFETY: The safety requirements guarantee that the refcount is non-zero.
+        unsafe { bindings::of_node_put(obj.cast().as_ptr()) };
+    }
+}

-- 
2.55.0

